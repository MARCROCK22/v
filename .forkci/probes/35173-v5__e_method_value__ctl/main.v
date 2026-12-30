fn show[T](value T) string {
	return 'show ${value}'
}
struct A {}
fn (a A) first[T](x T) string { return 'first ${x}' }
struct Hold {
	cb fn (int) string = A{}.first[int]
}
fn main() {
	_ := show(u8(9))
	h := Hold{}
	println(h.cb(4))
}
