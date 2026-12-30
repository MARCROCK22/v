struct Point {
	x int
}

type Num = int | string

fn main() {
	mut names := ['a', 'b']
	for mut n in names {
		f := [n]!
		println(f)
		println(f[0] + '!')
	}
	mut points := [Point{1}]
	for mut p in points {
		f := [p, Point{2}]!
		println(f[0].x + f[1].x)
	}
	mut nums := [Num(1), Num('a')]
	for mut n in nums {
		f := [n]!
		println(f[0] is int)
	}
	mut rows := [[1, 2]]
	for mut r in rows {
		f := [r, [3]]!
		println(f)
	}
	mut floats := [1.5]
	for mut v in floats {
		println([v, 2.5]!)
	}
}
