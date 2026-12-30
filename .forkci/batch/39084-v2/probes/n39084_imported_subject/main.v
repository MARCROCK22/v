import a.shape as inner
import shape

const own = 5
const minus = -3
const yes = true
const word = 'x'
const half = 1.50

fn main() {
	$match shape.size {
		own { println('own') }
		$else { println('wrong else') }
	}
	$match shape.size {
		4, own { println('number and own') }
		$else { println('wrong else') }
	}
	$match shape.size {
		shape.limit { println('wrong limit') }
		inner.size { println('wrong inner') }
		shape.mask { println('mask') }
		$else { println('wrong else') }
	}
	$match inner.size {
		own { println('wrong own') }
		7 { println('7') }
	}
}
