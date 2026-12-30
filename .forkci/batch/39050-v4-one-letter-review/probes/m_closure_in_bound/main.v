fn same[T](x T) T {
	return x
}

fn one(f fn () int) int {
	return f()
}

fn main() {
	names := ['a', 'b', 'c']
	println(same(names)[one(fn () int {
		y := 1
		return y
	})..].join('-'))
}
