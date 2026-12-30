fn show[T](value T) string {
	return 'show ${value}'
}
struct Hold {
	cbs []fn (int) string = [show[int]]
}
fn main() {
	h := Hold{}
	println(h.cbs[0](4))
}
