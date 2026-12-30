import lib

fn show[T](value T) string {
	return 'show ${value}'
}
fn main() {
	println(lib.Opt{}.text)
}
