fn same[T](x T) T {
	return x
}

fn part[T](s T) int {
	y := same(s)[1..]
	return y.len + y[0]
}

fn main() {
	println(part([1, 2, 3]))
}
