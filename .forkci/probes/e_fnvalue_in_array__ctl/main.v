fn show[T](value T) string {
	return 'show ${value}'
}
struct Hold {
	cbs []fn (int) string = [show[int]]
}
fn main() {
	_ := show(u8(9))
	h := Hold{}
	println(h.cbs[0](4))
}
