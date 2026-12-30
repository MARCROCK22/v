module main

const ratio = 1.5
const big = ratio > 1.2

fn main() {
	$if big == 1 {
		println('0 then')
	} $else {
		println('0 else')
	}
}
