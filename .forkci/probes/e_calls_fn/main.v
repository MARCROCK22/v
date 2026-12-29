fn show[T](value T) string {
	return 'show ${value}'
}
fn named() string { return show(4) }
struct Hold {
	text string = named()
}
fn main() {
	h := Hold{}
	println(h.text)
}
