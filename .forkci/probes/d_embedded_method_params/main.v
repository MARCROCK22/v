fn show[T](value T) string {
	return 'show ${value}'
}
@[params]
struct Opt {
	text string = show(4)
}
struct A {}
fn (a A) go_on(o Opt) string { return o.text }
struct B {
	A
}
fn main() {
	b := B{}
	println(b.go_on())
}
