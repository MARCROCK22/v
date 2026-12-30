fn make_channel[T](n int) chan []T {
	return chan []T{cap: n}
}

fn fill[T](c chan []T, x T) chan []T {
	c <- [x]
	return c
}

fn main() {
	a := fill(make_channel[int](1), 4)
	println(<-a)
	b := fill(chan []string{cap: 1}, 'q')
	println(<-b)
}
