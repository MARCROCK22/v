fn same[T](x T) T {
	return x
}

fn count[T](list []T) int {
	return list.len
}

fn main() {
	names := ['a', 'b', 'c']
	println(count(same(names)[0..2]))
}
