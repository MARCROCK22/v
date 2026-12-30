module main

import shape

$match shape.size {
	4 {
		fn picked() string {
			return 'four'
		}
	}
	5 {
		fn picked() string {
			return 'five'
		}
	}
	$else {
		fn picked() string {
			return 'else'
		}
	}
}

$match shape.name {
	'x' {
		const word = 'w_x'
	}
	$else {
		const word = 'w_else'
	}
}

fn main() {
	println(picked())
	println(word)
}
