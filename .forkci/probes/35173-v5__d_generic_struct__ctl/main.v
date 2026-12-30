fn show[T](value T) string {
	return 'show ${value}'
}
struct Box[T] {
	v    T
	text string = show(4)
}
struct O {
	b Box[int]
}
fn main() {
	_ := show(u8(9))
	println(O{}.b.text)
}
