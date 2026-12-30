import shape

const own = 5

fn main() {
	$match own {
		shape.double { println('then') }
		$else { println('else') }
	}
}
