module main

const debug = u8(5)

fn main() {
	$if debug {
		println('debug')
	} $else {
		println('else')
	}
	println(debug)
}
