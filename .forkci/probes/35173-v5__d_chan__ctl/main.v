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
	ch := chan Hold{cap: 1}
	ch <- Hold{}
	h := <-ch
	println(h.cb())
}
