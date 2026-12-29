import lib

fn show[T](value T) string {
	return 'show ${value}'
}
fn main() {
	_ := show(u8(9))
	$for m in lib.Command.methods { println(lib.Command{}.$m()) }
}
