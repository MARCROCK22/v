module main

import shape


fn main() {
	$match shape.size {
		5 { println('five') }
		$else { println('else') }
	}
}
