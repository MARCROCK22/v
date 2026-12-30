fn show[T](value T) string {
	return 'show ${value}'
}
struct Hold {
	text string = [show(4)][0]
}
fn main() {
	_ := show(u8(9))
	h := Hold{}
	println(h.text)
}
