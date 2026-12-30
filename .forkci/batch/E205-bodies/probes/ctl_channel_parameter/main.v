fn first[T](c chan []T) T {
	r := <-c
	return r[0]
}

fn run[T](x T) {
	c := chan []T{cap: 1}
	c <- [x, x]
	println(first(c))
}

fn main() {
	run(1)
	run('s')
}
