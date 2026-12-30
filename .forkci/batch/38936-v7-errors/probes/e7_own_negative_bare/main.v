module main

const low = -5
const ratio = -1.5
const size = 5
const on = true

fn main() {
	$if low {
		println('0 then')
	} $else {
		println('0 else')
	}
	$if !low {
		println('1 then')
	} $else {
		println('1 else')
	}
}
