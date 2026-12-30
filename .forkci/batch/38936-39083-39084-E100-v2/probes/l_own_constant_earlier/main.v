module main

const size = 5

fn main() {
	$if size == 5 {
		println('then')
	} $else {
		println('else')
	}
	println(size)
}
