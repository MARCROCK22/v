const letter = `b`

fn main() {
	$if letter < `c` {
		println('0 then')
	} $else {
		println('0 else')
	}
	$if letter >= `b` {
		println('1 then')
	} $else {
		println('1 else')
	}
	$if letter > `b` {
		println('2 then')
	} $else {
		println('2 else')
	}
}
