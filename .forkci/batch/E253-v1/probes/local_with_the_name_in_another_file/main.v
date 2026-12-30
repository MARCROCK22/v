module main

fn show[T](x T) {
	item := x
	$if item is int {
		println('int')
	} $else {
		println('other')
	}
	for item in ['a'] {
		$if item is string {
			println('string')
		} $else {
			println('other')
		}
	}
}

fn main() {
	show(1)
	println(make().n)
}
