fn zero_of[T](x ?T) T {
	return typeof(x).payload_type{}
}

fn main() {
	println(zero_of(?int(5)))
}
