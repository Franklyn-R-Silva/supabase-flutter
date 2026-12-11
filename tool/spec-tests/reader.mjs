// The reader of supabase-flutter: finds the spec tests in the text of a Dart test file. The sync
// and the check of supabase/sdk see the spec tests of this repository only through it, so a test
// it misses does not exist for them.
//
// A spec test is a call of `specTest` from package:supabase_test/spec_test.dart. It knows these
// forms:
//
//   specTest('<id>', ...)                                             implemented
//   specTest('<id>', skip: SpecSkip.notImplemented, ...)              not_implemented
//   specTest('<id>', skip: SpecSkip.notApplicable('<reason>'), ...)   not_applicable
//   specTest('<id>', skip: SpecSkip.pending('<issue>'), ...)          pending
//   specTest('<id>', mock: true, ...)                                 backend mock; stack without it
//
// It reads the file with a scanner, not with a Dart parser. Only the named arguments `skip` and
// `mock` of the call itself count, so nothing in the body of a test is taken for one. A call may
// span lines. A call in a comment or in a string literal is not read.

/**
 * Two copies of `text`: in `code` every comment and the inside of every string literal are
 * spaces, in `noComments` only every comment is. Both keep the length and the line breaks of
 * `text`, so an offset means the same in all three.
 */
function blank(text) {
  const code = text.split("");
  const noComments = text.split("");
  const hide = (copies, from, to) => {
    for (let at = from; at < Math.min(to, text.length); at++) {
      if (text[at] !== "\n") for (const copy of copies) copy[at] = " ";
    }
  };

  // Scans code from `from` to the `}` that it did not open, such as the end of an interpolation,
  // and returns the index of that `}`, or the length of `text`.
  const scanCode = (from) => {
    let depth = 0;
    let at = from;
    while (at < text.length) {
      const start = at;
      if (text.startsWith("//", at)) {
        at = text.indexOf("\n", at);
        if (at === -1) at = text.length;
        hide([code, noComments], start, at);
      } else if (text.startsWith("/*", at)) {
        // Block comments nest in Dart.
        let nesting = 0;
        do {
          const step = text.startsWith("/*", at) ? 1 : text.startsWith("*/", at) ? -1 : 0;
          nesting += step;
          at += step === 0 ? 1 : 2;
        } while (nesting > 0 && at < text.length);
        hide([code, noComments], start, at);
      } else if (text[at] === "'" || text[at] === '"') {
        at = scanString(at);
      } else {
        if (text[at] === "{") depth++;
        if (text[at] === "}" && depth-- === 0) return at;
        at++;
      }
    }
    return at;
  };

  // Scans the string literal whose quote is at `quoteAt` and returns the index just past it.
  const scanString = (quoteAt) => {
    const raw = text[quoteAt - 1] === "r" && !/\w/.test(text[quoteAt - 2] ?? "");
    const quote = text.startsWith(text[quoteAt].repeat(3), quoteAt)
      ? text[quoteAt].repeat(3)
      : text[quoteAt];
    let at = quoteAt + quote.length;
    while (at < text.length && !text.startsWith(quote, at)) {
      const start = at;
      if (!raw && text.startsWith("${", at)) {
        at = scanCode(at + 2) + 1;
      } else {
        at += !raw && text[at] === "\\" ? 2 : 1;
      }
      hide([code], start, at);
    }
    return at + quote.length;
  };

  for (let at = 0; at < text.length; at = scanCode(at) + 1);
  return { code: code.join(""), noComments: noComments.join("") };
}

/**
 * The arguments of the call whose `(` is at `open` in `code`, as the offsets each one starts and
 * ends at. `undefined` when the list does not close.
 */
function argumentsOf(code, open) {
  const ranges = [];
  let depth = 0;
  let start = open + 1;
  for (let at = open; at < code.length; at++) {
    if ("([{".includes(code[at])) {
      depth++;
    } else if (")]}".includes(code[at]) && --depth === 0) {
      return [...ranges, [start, at]];
    } else if (code[at] === "," && depth === 1) {
      ranges.push([start, at]);
      start = at + 1;
    }
  }
  return undefined;
}

/** The named arguments among `args`: the text of each value, by its name. */
function namedArguments(args) {
  const named = new Map();
  for (const argument of args) {
    const match = /^\s*(\w+)\s*:([\s\S]*)$/.exec(argument);
    if (match) named.set(match[1], match[2].trim());
  }
  return named;
}

const STRING = `'((?:[^'\\\\]|\\\\.)*)'|"((?:[^"\\\\]|\\\\.)*)"`;
const ID = new RegExp(`^\\s*(?:${STRING})`);
const SKIP = /^(?:const\s+)?SpecSkip\s*\.\s*(notImplemented|notApplicable|pending)\b([\s\S]*)$/;
// The argument of `SpecSkip.notApplicable` and `SpecSkip.pending`: one string literal, or several
// next to each other, which is how Dart splits a string that is too long for a line.
const DETAIL = new RegExp(`^\\(\\s*((?:(?:${STRING})\\s*)+),?\\s*\\)$`);

const literal = (match) => match[1] ?? match[2];
const lineAt = (text, offset) => text.slice(0, offset).split("\n").length;

/** The state the `skip` argument of a test gives it. `skip` is `undefined` when it has none. */
function stateOf(skip) {
  if (skip === undefined) {
    return { state: "implemented" };
  }
  const [, member, argument] = SKIP.exec(skip) ?? [];
  if (member !== "notApplicable" && member !== "pending") {
    // `SpecSkip.notImplemented`, and a `skip` this reader cannot read. That test does not run
    // either, so it is not counted as one that does.
    return { state: "not_implemented" };
  }
  // With an argument that is no string literal there is no detail, and the check asks for it.
  const strings = DETAIL.exec(argument.trim())?.[1];
  const detail = strings && [...strings.matchAll(new RegExp(STRING, "g"))].map(literal).join("");
  return {
    state: member === "pending" ? "pending" : "not_applicable",
    ...(detail ? { detail } : {}),
  };
}

/**
 * The spec tests in the text of a Dart test file.
 *
 * @param {string} text
 * @returns {import("@supabase/spec-test-sync").FoundTest[]}
 */
export function readSpecTests(text) {
  const { code, noComments } = blank(text);
  const tests = [];
  for (const call of code.matchAll(/(?<![.\w])specTest\(/g)) {
    const open = call.index + "specTest".length;
    const args = argumentsOf(code, open)?.map(([from, to]) => noComments.slice(from, to));
    const id = args === undefined ? null : ID.exec(args[0]);
    if (id === null) {
      continue;
    }
    const named = namedArguments(args);
    tests.push({
      id: literal(id),
      ...stateOf(named.get("skip")),
      backend: named.get("mock") === "true" ? "mock" : "stack",
      line: lineAt(text, text.indexOf(literal(id), open)),
    });
  }
  return tests;
}
