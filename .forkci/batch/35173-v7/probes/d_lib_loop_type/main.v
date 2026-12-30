import lib

fn show[T](value T) string {
	return 'show ${value}'
}
fn main() {
	$for m in lib.Command.methods { println(lib.Command{}.$m()) }
}
