fn show[T](value T) string {
	return 'show ${value}'
}
interface Named {
	name() string
}
fn (n Named) all() string { return show(n.name()) }
struct A {}
fn (a A) name() string { return 'a' }
fn main() {
	_ := show(u8(9))
	println(Named(A{}).all())
}
