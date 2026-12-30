// Lambdas that compile without the change: they have to give the same result.
enum Color {
	red
	green
}

struct P {
	x     int
	name  string
	color Color
	tags  []string
	opt   ?int
	next  &P = unsafe { nil }
	call  fn (int) int = unsafe { nil }
}

fn (p P) big() bool {
	return p.x > 1
}

fn (p &P) long(n int) bool {
	return p.name.len > n
}

interface Named {
	name string
	long(n int) bool
}

type Value = P | int | string

type Id = int

fn (i Id) even() bool {
	return i % 2 == 0
}

fn is_big(p P) bool {
	return p.x > 1
}

fn check[T](value T) bool {
	return '${value}'.len > 1
}

fn largest[T](values []T, limit T) []T {
	return values.filter(|x| x > limit).sorted(|x, y| y < x)
}

fn main() {
	ps := [P{ x: 1, name: 'a', opt: 1, tags: ['t'] }, P{ x: 2, name: 'bcd', color: .green }]
	refs := [&ps[0], &ps[1]]
	values := [Value(1), Value('two'), Value(ps[1])]
	named := [Named(ps[0]), Named(ps[1])]
	opts := [?int(1), ?int(none)]
	limit := 1
	mut seen := 0
	println('1 ' + ps.filter(|p| p.x > limit).len.str())
	println('2 ' + ps.any(|p| p.big()).str())
	println('3 ' + ps.any(|p| p.long(2)).str())
	println('4 ' + ps.any(|p| p.color == .green).str())
	println('5 ' + ps.any(|p| 't' in p.tags).str())
	println('6 ' + ps.filter(|p| (p.opt or { 0 }) == 1).len.str())
	println('7 ' + ps.any(|p| isnil(p.next)).str())
	println('8 ' + ps.any(|p| is_big(p)).str())
	println('9 ' + refs.any(|p| p.x == 2).str())
	println('10 ' + refs.any(|p| p.big()).str())
	println('11 ' + refs.any(|p| is_big(*p)).str())
	println('12 ' + values.any(|v| v is string).str())
	println('13 ' + values.filter(|v| v !is int).len.str())
	println('14 ' + values.any(|v| if v is string { v.len == 3 } else { false }).str())
	println('15 ' + values.count(|v| match v {
		int { v == 1 }
		string { v == 'two' }
		P { v.x == 2 }
	}).str())
	println('16 ' + values.any(|v| v is P && v.x == 2).str())
	println('17 ' + named.any(|n| n.name == 'a').str())
	println('18 ' + named.any(|n| n.long(2)).str())
	println('19 ' + opts.filter(|o| (o or { 0 }) == 1).len.str())
	println('20 ' + opts.any(|o| o == none).str())
	println('21 ' + [Id(1), Id(2)].any(|i| i.even()).str())
	println('22 ' + [1, 2].any(|x| x in [2, 3]).str())
	println('23 ' + [1, 2].any(|x| check(x)).str())
	println('24 ' + 'abc'.runes().any(|r| r == `b`).str())
	println('25 ' + 'abc'.bytes().filter(|c| c != `b`).bytestr())
	println('26 ' + [[1], [2, 3]].filter(|a| a.len > 1).str())
	println('27 ' + [[1], [2, 3]].any(|a| a[0] == 2).str())
	println('28 ' + [[1], [2, 3]].any(|a| a.any(|x| x == 3)).str())
	println('29 ' + [{
		'k': 1
	}].any(|m| m['k'] == 1).str())
	println('30 ' + [{
		'k': 1
	}].any(|m| 'z' in m).str())
	println('31 ' + [fn (x int) bool {
		return x > 0
	}].any(|f| f(1)).str())
	println('32 ' + ps.sorted(|a, b| b.x < a.x)[0].name)
	println('33 ' + ps.sorted(|a, b| a.name.len > b.name.len)[0].name)
	println('34 ' + refs.sorted(|a, b| b.x < a.x)[0].name)
	println('35 ' + largest([1, 3, 2], 1).str())
	println('36 ' + largest(['a', 'c', 'b'], 'a').str())
	println('37 ' + [1.5, 0.5].sorted(|x, y| x < y).str())
	println('38 ' + [u8(200), 100].filter(|x| x > 150).str())
	println('39 ' + [1, 2].any(|x| x == limit && seen == 0).str())
	println('40 ' + [true, false].filter(|x| x).str())
	println('41 ' + [true, false].filter(|x| !x).str())
	println('42 ' + [1, 2]!.count(|x| x > 1).str())
	println('43 ' + [Color.red, .green].filter(|c| c == .green).str())
	println('44 ' + [i64(1), 2].any(|x| x == 2).str())
	println('45 ' + [1, 2].filter(|_| true).str())
	println('46 ' + [1, 2].filter(|x| unsafe { x > 1 }).str())
	seen++
}
