struct W {
	n int
}

fn (w W) of[U](value U) int {
	return w.n * int(value)
}

fn (w W) name[U](_ U) string {
	return U.name
}

fn (w W) two[A, B](_ A, _ B) string {
	return '${A.name},${B.name}'
}

fn (w W) same[U](value U) U {
	return value
}

struct P {
	x int
	s string
}

type Num = f64 | int
type Ids = []int

fn main() {
	w := W{1}
	d := W{-1}
	xs := [1, 3, 2]
	ps := [P{1, 'a'}, P{2, 'b'}]
	refs := [&P{1, 'a'}]
	sums := [Num(1), Num(2.5)]
	m := {
		'k': 1
	}
	println('1 ' + xs.any(|x| w.of(x) == 3).str())
	println('2 ' + xs.all(|x| w.of(x) > 0).str())
	println('3 ' + xs.filter(|x| w.of(x) > 1).str())
	println('4 ' + xs.count(|x| w.of(x) > 1).str())
	println('5 ' + xs.sorted(|x, y| d.of(x) < d.of(y)).str())
	println('6 ' + xs.any(|x| w.name(x) == 'int').str())
	println('7 ' + ['a'].any(|x| w.name(x) == 'string').str())
	println('8 ' + ps.any(|p| w.name(p) == 'P').str())
	println('9 ' + ps.filter(|p| w.of(p.x) == 2).len.str())
	println('10 ' + refs.any(|p| w.name(p) == '&P').str())
	println('11 ' + sums.any(|x| w.name(x) == 'Num').str())
	println('12 ' + [xs].any(|x| w.name(x) == '[]int').str())
	println('13 ' + xs.any(|x| w.two(x, 'a') == 'int,string').str())
	println('14 ' + xs.filter(|x| w.same(x) == 3).str())
	println('15 ' + xs.any(|x| w.of(w.same(x)) == 3).str())
	println('16 ' + xs.any(|x| w.of(x + 1) == 4).str())
	println('17 ' + [1, 2]!.any(|x| w.of(x) == 2).str())
	println('18 ' + m.values().all(|x| w.of(x) == 1).str())
	println('19 ' + m.keys().all(|x| w.name(x) == 'string').str())
	println('20 ' + Ids([1, 2]).any(|x| w.of(x) == 2).str())
	println('21 ' + xs.filter(|x| [2, 3].any(|y| w.of(x) == w.of(y))).str())
	println('22 ' + xs.map(|x| xs.filter(|y| w.of(y) < w.of(x)).len).str())
	println('23 ' + ps.sorted(|p, q| d.of(p.x) < d.of(q.x))[0].s)
	println('24 ' + xs.map(it * 2).any(|x| w.of(x) == 6).str())
	println('25 ' + xs.filter(|x| w.of[int](x) == 3).str())
	for _ in 0 .. 1 {
		mut zs := xs.clone()
		zs.sort(|x, y| d.of(x) < d.of(y))
		println('26 ' + zs.str())
	}
}
