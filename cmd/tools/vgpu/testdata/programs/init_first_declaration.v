enum First {
	a
	b
	c
}

fn twice[T](a T) []T {
	return [a, a]
}

fn run(n int) int {
	add := fn [n] (arg int) int {
		return arg + n
	}
	return add(n * 2)
}

fn main() {
	println(run(3))
	println(twice(run(4)))
	println(twice('x'))
	println(First.b)
}
