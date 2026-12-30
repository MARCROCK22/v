fn show[T](value T) string {
	return 'show ${value}'
}
struct Hold {
	cb  fn () string = fn () string {
		return show(4)
	}
	val int = 3
}
fn (h Hold) text() string { return h.cb() }
interface Iface {
	text() string
}
fn main() {
	_ := show(u8(9))
	i := Iface(Hold{})
	println(i.text())
}
