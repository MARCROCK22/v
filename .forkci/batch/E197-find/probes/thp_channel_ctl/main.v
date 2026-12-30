fn first[U](c chan U) U {
	return <-c
}

fn run[T](x T) {
	c := chan T{cap: 1}
	c <- x
	println(first(c))
}

fn main() {
	run(1)
	run('s')
}
