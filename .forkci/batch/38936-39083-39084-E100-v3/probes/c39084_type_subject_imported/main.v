import shape

const own = 5
const minus = -3
const yes = true
const word = 'x'
const half = 1.50

fn main() {
	$match $int {
		shape.size {
			println('shape.size')
		}
		$else {
			println('else')
		}
	}
	$match $string {
		shape.size {
			println('shape.size')
		}
		shape.name {
			println('shape.name')
		}
		$else {
			println('else')
		}
	}
}
