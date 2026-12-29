fn same[T](x T) T {
	return x
}

fn need(x int) int {
	return x
}

fn wrap[T](x T) int {
	return need(int(same(x)))
}

fn main() {
	println(wrap(2))
	println(wrap(1.5))
	println(wrap(u8(7)))
}
