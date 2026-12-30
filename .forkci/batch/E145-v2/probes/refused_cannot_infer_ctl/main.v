fn make[T](count ?int) []T {
	return []T{len: count or { 0 }}
}

fn main() {
	println(make(none).len)
}
