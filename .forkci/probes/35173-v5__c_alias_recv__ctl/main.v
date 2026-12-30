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
fn (h H2) go_on() string { return h.cb() }
fn main() {
	_ := show(u8(9))
	println(H2(Hold{}).go_on())
}
