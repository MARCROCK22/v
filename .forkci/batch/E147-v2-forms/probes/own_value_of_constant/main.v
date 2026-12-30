module main

const size = 5
const doubled = size * 2
const level = u8(5)
const on = true

const count = $if level == 5 { u8(3) } $else { u8(4) }
const more = count + 1

fn main() {
	$if count == 3 {
		println('three')
	}
	$if more == 4 {
		println('four')
	} $else {
		println('wrong')
	}
}
