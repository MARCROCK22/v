fn show[T](value T) string {
	return 'show ${value}'
}
@[params]
struct Opt {
	text string = show(4)
}
interface Iface {
	go_on(o Opt) string
}
struct A {}
fn (a A) go_on(o Opt) string { return o.text }
fn main() {
	_ := show(u8(9))
	i := Iface(A{})
	println(i.go_on())
}
