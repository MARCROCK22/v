fn show[T](value T) string {
	return 'show ${value}'
}
struct Hold {
	cb fn (int) string = show[int]
}
fn main() {
	_ := show(u8(9))
	println(Hold{}.cb(4))
}
