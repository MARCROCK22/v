import shape

const own = 5
const minus = -3
const yes = true
const word = 'x'
const half = 1.50

const main_name = 'main'

fn main() {
	$match @OS {
		shape.os { println('linux') }
		$else { println('wrong else') }
	}
	$match @MOD {
		shape.os { println('wrong linux') }
		main_name { println('main') }
	}
}
