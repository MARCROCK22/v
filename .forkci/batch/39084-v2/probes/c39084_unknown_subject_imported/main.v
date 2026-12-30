import shape

const own = 5
const minus = -3
const yes = true
const word = 'x'
const half = 1.50

fn check(x int) string {
	$match x {
		shape.size { return 'size' }
		$else { return 'else' }
	}
	return ''
}

fn main() {
	println(check(5))
}
