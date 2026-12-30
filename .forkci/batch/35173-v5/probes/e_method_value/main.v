fn show[T](value T) string {
	return 'show ${value}'
}
struct A {}
fn (a A) first[T](x T) string { return 'first ${x}' }
struct Hold {
	cb fn (int) string = A{}.first[int]
}
fn main() {
	h := Hold{}
	println(h.cb(4))
}
