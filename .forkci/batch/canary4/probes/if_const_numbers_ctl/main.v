const mask = 0x10
const limit = 1_000_000
const ratio = 1.5
const sum = 5

fn main() {
	$if mask == 0x10 {
		println('mask is 16')
	} $else {
		println('mask is not 16')
	}
	$if limit > 999_999 {
		println('limit is above 999999')
	} $else {
		println('limit is not above 999999')
	}
	$if ratio == 1.5 {
		println('ratio is 1.5')
	} $else {
		println('ratio is not 1.5')
	}
	$if sum == 5 {
		println('sum is 5')
	} $else {
		println('sum is not 5')
	}
}
