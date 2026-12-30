fn list() []string {
	return ['a', 'b']
}

fn same[T](x T) T {
	return x
}

fn last() string {
	return list().clone().last()
}

fn main() {
	println(same(1))
	println(last())
}
