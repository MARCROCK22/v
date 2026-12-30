const mask = 0x10
const limit = 1_000_000
const ratio = 1.5

fn main() {
	$if mask == 16 {
		println('mask is 16')
	} $else {
		println('mask is not 16')
	}
	$if limit == 1000000 {
		println('limit is 1000000')
	} $else {
		println('limit is not 1000000')
	}
	$if ratio > 1.0 {
		println('ratio is above 1.0')
	} $else {
		println('ratio is not above 1.0')
	}
}
