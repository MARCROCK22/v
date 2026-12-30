module main

const size = 5
const doubled = size * 2
const level = u8(5)
const on = true

fn main() {
	$match level {
		4 {
			println('four')
		}
		5 {
			println('five')
		}
		$else {
			println('else')
		}
	}
}
