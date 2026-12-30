struct Vec[T] {
	x T
	y T
}

fn vec[T](x T, y T) Vec[T] {
	return Vec[T]{x, y}
}

fn run(x int) int {
	a := fn () Vec[f64] {
		return Vec[f64]{1.0, 2.5}
	}
	println(a().y)
	b := fn () []Vec[f64] {
		return [Vec[f64]{1.0, 3.5}]
	}
	println(b()[0].y)
	c := fn () []int {
		return [1, 2]
	}
	println(c()[1])
	return x
}

fn main() {
	println(run(7))
	println(vec(1, 2).y)
}
