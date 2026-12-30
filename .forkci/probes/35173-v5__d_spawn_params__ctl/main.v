fn show[T](value T) string {
	return 'show ${value}'
}
@[params]
struct Opt {
	text string = show(4)
}
fn text_of(o Opt) string { return o.text }
fn main() {
	_ := show(u8(9))
	t := spawn text_of()
	println(t.wait())
}
