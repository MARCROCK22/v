fn show[T](value T) string {
	return 'show ${value}'
}
struct Hold {
	cb  fn () string = fn () string {
		return show(4)
	}
	val int = 3
}
fn main() {
	_ := show(u8(9))
	defer { println(Hold{}.cb()) }
	println('x')
}
