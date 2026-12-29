struct Point {
	x int
}

fn run[T](x T) [][]T {
	pair := fn [T](x T) [][]T {
		return [[x], [x, x]]
	}
	return pair[T](x)
}

fn main() {
	println(run([1, 2]))
	println(run({
		'a': 1
	}))
	println(run(Point{3})[1].len)
	p := &Point{4}
	println(run(p)[1][1].x)
	println(run([1, 2]!))
}
