fn show[T](value T) string {
	return 'show ${value}'
}
struct Hold {
	cb  fn () string = fn () string {
		return show(4)
	}
	val int = 3
}
struct O {
	h Hold = Hold{val: 5}
}
fn main() {
	_ := show(u8(9))
	println(O{}.h.cb())
}
