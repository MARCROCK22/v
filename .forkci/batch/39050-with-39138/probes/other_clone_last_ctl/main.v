fn plain(x []string) []string {
	return x
}

fn same[T](x T) T {
	return x
}

fn main() {
	a := ['a', 'b']
	println(same(1))
	println(plain(a).clone().last())
}
