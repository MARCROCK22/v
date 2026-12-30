fn show[T](value T) string {
	return 'show ${value}'
}
struct Box[T] {
	v T
}
fn (b Box[T]) get() T { return b.v }
struct Hold {
	cb fn () int = fn () int { return Box{v: 4}.get() }
}
fn main() {
	_ := show(u8(9))
	h := Hold{}
	println(h.cb())
}
