struct Point {
	x int
}

fn main() {
	mut a := [1, 2]
	for mut x in a {
		for v in [x, 9] {
			println(v)
		}
		for i, v in [x, x]! {
			println(i + v)
		}
		mut sum := 0
		for v in [x, x + 1] {
			sum += v
		}
		println(sum)
	}
	mut names := ['a', 'b']
	for mut n in names {
		for s in [n] {
			println(s + '!')
		}
	}
	mut points := [Point{4}]
	for mut p in points {
		for q in [p] {
			println(q.x)
		}
	}
}
