const mask = 0x10
const size = 5
const ratio = 1.5

fn main() {
	$if mask != 16 {
		println('mask is not 16')
	} $else {
		println('mask is 16')
	}
	$if (size) == 5 {
		println('size is 5')
	} $else {
		println('size is not 5')
	}
	$if ratio == 1.50 {
		println('ratio is 1.5')
	} $else {
		println('ratio is not 1.5')
	}
	$if size == 0b101 {
		println('size is 0b101')
	} $else {
		println('size is not 0b101')
	}
}
