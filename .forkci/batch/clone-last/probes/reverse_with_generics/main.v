fn list() []string {
	return ['a', 'b']
}

fn same[T](x T) T {
	return x
}

fn main() {
	println(same(1))
	println(list().reverse().last())
	println(list().last())
}
