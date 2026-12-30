fn show[T](value T) string {
	return 'show ${value}'
}
struct Box[T] {
	v T
}
struct Hold {
	n int = Box[int]{v: 4}.v
}
fn main() {
	_ := show(u8(9))
	h := Hold{}
	println(h.n)
}
