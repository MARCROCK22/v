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
	m := map[string]Hold{}
	h := m['a']
	println(h.val)
	println(isnil(h.cb))
}
