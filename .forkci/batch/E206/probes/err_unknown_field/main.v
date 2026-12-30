fn run[T](x T) {
	c := chan []T{size: 1}
	println(c.len)
	println(x)
}

fn main() {
	run(1)
}
