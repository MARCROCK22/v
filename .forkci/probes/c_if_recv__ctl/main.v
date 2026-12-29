fn show[T](value T) string {
	return 'show ${value}'
}
struct Hold {
	cb  fn () string = fn () string {
		return show(4)
	}
	val int = 3
}
fn yes() bool { return true }
fn main() {
	_ := show(u8(9))
	println((if yes() { Hold{} } else { Hold{val: 1} }).cb())
}
