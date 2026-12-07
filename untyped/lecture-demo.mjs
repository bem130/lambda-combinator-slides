// 第1回のチャーチ数を整数と適用の形で表示する。
const one = f => x => f(x);
const two = f => x => f(f(x));
const three = f => x => f(f(f(x)));
const add = m => n => f => x => m(f)(n(f)(x));
const multiply = m => n => f => m(n(f));
const toInteger = n => n(x => x + 1)(0);
const showApplications = n => n(x => `f(${x})`)('x');

const sum = add(one)(two);
const product = multiply(two)(three);
console.log('ADD 1 2:', toInteger(sum), showApplications(sum));
console.log('MUL 2 3:', toInteger(product), showApplications(product));

// 第2回の項。適用を2要素の配列で表す。
const apply = (head, ...args) => args.reduce((left, right) => [left, right], head);
const rules = {
  I: { arity: 1, rewrite: x => x },
  K: { arity: 2, rewrite: x => x },
  S: { arity: 3, rewrite: (x, y, z) => apply(x, z, apply(y, z)) },
  ι: { arity: 1, rewrite: x => apply(x, 'S', 'K') },
};

function reduceOnce(term) {
  if (!Array.isArray(term)) return null;

  const args = [];
  let head = term;
  while (Array.isArray(head)) {
    const [left, right] = head;
    args.unshift(right);
    head = left;
  }

  const rule = Object.hasOwn(rules, head) ? rules[head] : undefined;
  if (rule && args.length >= rule.arity) {
    return apply(rule.rewrite(...args.slice(0, rule.arity)), ...args.slice(rule.arity));
  }

  const [left, right] = term;
  const shorterLeft = reduceOnce(left);
  if (shorterLeft !== null) return [shorterLeft, right];
  const shorterRight = reduceOnce(right);
  return shorterRight === null ? null : [left, shorterRight];
}

function show(term) {
  if (!Array.isArray(term)) return term;
  const [left, right] = term;
  const rightText = Array.isArray(right) ? `(${show(right)})` : right;
  return `${show(left)} ${rightText}`;
}

function trace(term) {
  console.log(`\n${show(term)}`);
  for (let i = 0; i < 100; i += 1) {
    const next = reduceOnce(term);
    if (next === null) return;
    console.log(`  → ${show(next)}`);
    term = next;
  }
  throw new Error('簡約が100手以内に止まらなかった');
}

const a = apply('ι', 'ι');
const b = apply('ι', a);
const c = apply('ι', b);
const d = apply('ι', c);
for (const term of [a, apply(a, 'a'), b, c, d]) trace(term);
