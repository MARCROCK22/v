fn show[T](value T) string {
	return 'show ${value}'
}
struct Hold {
	cb  fn () string = fn () string {
		return show(4)
	}
	val int = 3
}
fn mk() Hold { return Hold{} }
fn main() {
	_ := show(u8(9))
	println(Hold{...mk(), val: 8}.cb())
}
