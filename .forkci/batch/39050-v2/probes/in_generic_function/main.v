fn same[T](x T) T {
	return x
}

fn find[T](list []T, i int, other T) T {
	return same(list)[i] or { other }
}

fn main() {
	println(find([1, 2], 7, -1))
	println(find(['a'], 0, 'none'))
}
