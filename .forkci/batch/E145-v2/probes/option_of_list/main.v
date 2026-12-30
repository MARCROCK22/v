fn total[T](items ?[]T, more []T) int {
	return (items or { []T{} }).len + more.len
}

fn main() {
	println(total(none, [1, 2]))
	println(total(['a'], ['b', 'c']))
}
