fn total[T](items ?[]T, more []T) int {
	return (items or { []T{} }).len + more.len
}

fn main() {
	println(total[int](none, [1, 2]))
	println(total[string](['a'], ['b', 'c']))
}
