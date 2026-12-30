fn same[T](x T) T {
	return x
}

fn up(s string) string {
	return s.to_upper()
}

fn pick(a string) fn (string) string {
	return fn [a] (b string) string {
		return a + b
	}
}

fn main() {
	list := [pick]
	println(same(list)[0]('x')('y'))
}
