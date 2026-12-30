module main

import shape

const own = 5

fn main() {
	$match own {
		shape.size { println('imported pattern') }
		$else { println('else') }
	}
	$match shape.size {
		own { println('own pattern') }
		$else { println('else') }
	}
}
