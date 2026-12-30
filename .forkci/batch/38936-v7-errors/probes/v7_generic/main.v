module main

const low = -5
const ratio = -1.5
const size = 5
const on = true

fn show[T](value T) {
	$if T is int && low < 0 {
		println('int then')
	} $else {
		println('else')
	}
}

fn main() {
	show(1)
	show('a')
}
