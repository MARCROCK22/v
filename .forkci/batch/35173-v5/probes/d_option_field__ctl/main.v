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
	h ?Hold = Hold{}
}
fn main() {
	_ := show(u8(9))
	o := O{}
	h := o.h or { return }
	println(h.cb())
}
