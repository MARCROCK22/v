fn make[T](count ?int) []T {
	return []T{len: count or { 0 }}
}

fn numbers() []int {
	return make(none)
}

fn main() {
	println(numbers().len)
}
