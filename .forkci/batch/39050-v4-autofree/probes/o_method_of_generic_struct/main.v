fn same[T](x T) T {
	return x
}
struct Box[T] {
	value T
}
fn (b Box[T]) start() string {
	return same(b.value)[0..2].to_upper()
}
fn main() {
	b := Box[string]{
		value: 'hello'
	}
	println(b.start())
}
