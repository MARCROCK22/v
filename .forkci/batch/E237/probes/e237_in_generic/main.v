fn same[T](x T) T {
	return x
}

fn listed[T](x T) []T {
	return [x]
}

fn up(s string) string {
	return s.to_upper()
}

fn run[T](list []T) string {
	return same(list)[0]('x')
}

fn main() {
	println(run([up]))
}
