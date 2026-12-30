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
	hs := [][]Hold{len: 1, init: []Hold{len: 1}}
	println(hs[0][0].cb())
}
