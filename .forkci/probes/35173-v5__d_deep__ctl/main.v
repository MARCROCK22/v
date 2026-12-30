fn show[T](value T) string {
	return 'show ${value}'
}
struct Hold {
	cb  fn () string = fn () string {
		return show(4)
	}
	val int = 3
}
struct A {
	h Hold
}
struct B {
	a A
}
struct C1 {
	b B
}
fn main() {
	_ := show(u8(9))
	c := C1{}
	println(c.b.a.h.cb())
}
