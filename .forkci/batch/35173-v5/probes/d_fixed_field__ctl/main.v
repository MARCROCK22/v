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
	hs [2]Hold
}
fn main() {
	_ := show(u8(9))
	o := O{}
	println(o.hs[1].cb())
}
