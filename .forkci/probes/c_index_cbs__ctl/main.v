fn show[T](value T) string {
	return 'show ${value}'
}
struct Hold {
	cbs []fn () string = [fn () string { return show(4) }]
}
fn main() {
	_ := show(u8(9))
	println(Hold{}.cbs[0]())
}
