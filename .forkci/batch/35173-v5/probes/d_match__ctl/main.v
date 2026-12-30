fn show[T](value T) string {
	return 'show ${value}'
}
struct Hold {
	cb  fn () string = fn () string {
		return show(4)
	}
	val int = 3
}
fn two() int { return 2 }
fn main() {
	_ := show(u8(9))
	h := match two() {
		2 { Hold{} }
		else { Hold{val: 1} }
	}
	println(h.cb())
}
