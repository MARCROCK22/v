fn show[T](value T) string {
	return 'show ${value}'
}
@[params]
struct Opt {
	text string = show(4)
}
struct A {}
fn (a A) go_on(o Opt) string { return o.text }
fn main() {
	_ := show(u8(9))
	println(A{}.go_on())
}
