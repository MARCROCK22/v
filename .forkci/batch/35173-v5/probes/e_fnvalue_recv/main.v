fn show[T](value T) string {
	return 'show ${value}'
}
struct Hold {
	cb fn (int) string = show[int]
}
fn main() {
	println(Hold{}.cb(4))
}
