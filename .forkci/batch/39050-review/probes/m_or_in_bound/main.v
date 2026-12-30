fn same[T](x T) T {
	return x
}

fn find(ok bool) ?int {
	if ok {
		return 2
	}
	return none
}

fn main() {
	names := ['a', 'b', 'c']
	println(same(names)[(find(false) or {
		n := 1
		n
	})..].join('-'))
}
