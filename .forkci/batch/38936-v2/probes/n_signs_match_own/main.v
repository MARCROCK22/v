module main



const my_size = 5
const my_on = true
const my_name = 'x'
const my_minus = -5

fn main() {
	$match my_minus {
		-5 { println('minus') }
		5 { println('plus') }
		$else { println('else') }
	}
	$match my_size {
		-5, 6 { println('minus') }
		5 { println('plus') }
		$else { println('else') }
	}
}
