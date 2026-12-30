struct Point {
	x int
}

enum Color {
	red
	green
}

type Num = int | string

fn main() {
	mut names := ['a', 'b']
	for mut s in names {
		println([s])
		println([s, 'z'])
	}
	mut points := [Point{1}]
	for mut p in points {
		l := [p]
		println(l[0].x)
	}
	mut colors := [Color.green]
	for mut c in colors {
		println([c])
	}
	mut floats := [1.5]
	for mut f in floats {
		println([f, 2.5])
	}
	mut rows := [[1, 2]]
	for mut r in rows {
		println([r])
	}
	mut fixed := [1, 2]!
	for mut x in fixed {
		println([x])
	}
	mut nums := [Num(1), Num('a')]
	for mut n in nums {
		l := [n]
		println(l[0] is int)
	}
	mut bytes := [u8(7)]
	for mut b in bytes {
		println([b])
	}
}
