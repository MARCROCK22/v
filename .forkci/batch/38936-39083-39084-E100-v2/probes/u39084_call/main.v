import shape

const own = 5

fn main() {
	$match own {
		shape.make() { println('then') }
		$else { println('else') }
	}
}
