fn same[T](x T) T {
	return x
}

fn part[T](s T) int {
	y := same(s)[1..]
	return y.len
}

fn main() {
	println(part('hello'))
	println(part([1, 2, 3]))
	println(part(['a']))
}
