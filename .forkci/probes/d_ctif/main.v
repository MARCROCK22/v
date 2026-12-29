fn show[T](value T) string {
	return 'show ${value}'
}
struct Hold {
	cb  fn () string = fn () string {
		return show(4)
	}
	val int = 3
}
fn main() {
	$if linux || windows { println(Hold{}.cb()) } $else { println('show 4') }
}
