fn show[T](value T) string {
	return 'show ${value}'
}
struct Command {}
fn (c Command) run() string { return show(1) }
interface Named {
	name() string
}
fn (n Named) all() string {
	mut r := ''
	$for m in Command.methods { r += Command{}.$m() }
	return r
}
struct A {}
fn (a A) name() string { return 'a' }
fn main() {
	_ := show(u8(9))
	println(Named(A{}).all())
}
