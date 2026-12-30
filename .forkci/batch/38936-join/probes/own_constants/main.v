module main

import shape

const own = 5
const word = 'w'
const flag = true

$if own == 5 && flag {
	const top = 'top'
} $else {
	const top = 'wrong'
}

fn main() {
	$if own == 5 {
		println('eq')
	}
	$if own > 4 && word == 'w' && flag {
		println('and')
	}
	$if !flag || own != 5 {
		println('wrong')
	} $else {
		println('else')
	}
	$match own {
		5 { println('match') }
		$else { println('wrong') }
	}
	println(top)
	println(shape.five())
}
