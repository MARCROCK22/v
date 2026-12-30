fn list[T](first ?T, rest ...T) string {
	v := first or { return 'none ${rest}' }
	return '${v} ${rest}'
}

fn main() {
	println(list[int](none, 1, 2))
}
