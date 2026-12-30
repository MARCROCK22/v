module main

import shape


fn main() {
	$match shape.minus {
		-5 { println('minus') }
		5 { println('plus') }
		$else { println('else') }
	}
	$match shape.size {
		-5, 6 { println('minus') }
		5 { println('plus') }
		$else { println('else') }
	}
}
