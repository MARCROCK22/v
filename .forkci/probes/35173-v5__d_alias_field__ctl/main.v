fn show[T](value T) string {
	return 'show ${value}'
}
struct Hold {
	cb  fn () string = fn () string {
		return show(4)
	}
	val int = 3
}
type H2 = Hold
struct O {
	h H2
}
fn main() {
	_ := show(u8(9))
	o := O{}
	println(o.h.cb())
}
