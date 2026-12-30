struct Point {
	x int
	y int
}

fn main() {
	items := {
		'a': [Point{1, 2}, Point{3, 4}]!
	}
	for p in items['a'] {
		println(p.x * 10 + p.y)
	}
}
