fn show[T](value T) string {
	return 'show ${value}'
}
struct Hold {
	text string = [show(4)][0]
}
fn main() {
	h := Hold{}
	println(h.text)
}
