module main

fn main() {
	$if size == 5 {
		println('then')
	} $else {
		println('else')
	}
	println(size)
}

const size = 5
