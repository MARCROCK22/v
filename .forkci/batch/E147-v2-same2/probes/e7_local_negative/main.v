module main

fn main() {
	local := -7
	$if local % 0 == 1 {
		println('0 then')
	} $else {
		println('0 else')
	}
	$if local / 0 == 0 {
		println('1 then')
	} $else {
		println('1 else')
	}
}
