import lib

fn show[T](value T) string {
	return 'show ${value}'
}
fn main() {
	_ := show(u8(9))
	println(lib.Opt{}.text)
}
