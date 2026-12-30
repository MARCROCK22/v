import shape

const own = 5

fn main() {
	$match own {
		shape.size { println('equal') }
		$else { println('else') }
	}
}
