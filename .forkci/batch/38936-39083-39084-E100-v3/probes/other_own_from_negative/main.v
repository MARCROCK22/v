module main

const low = -5
const up = low + 10

fn main() {
	$if up % 0 == 1 {
		println('0 then')
	} $else {
		println('0 else')
	}
}
