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
fn main() {
	_ := show(u8(9))
	h := H2{}
	println(h.cb())
}
