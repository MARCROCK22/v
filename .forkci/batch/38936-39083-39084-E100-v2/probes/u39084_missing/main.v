import shape

const own = 5

fn main() {
	$match own {
		shape.missing { println('then') }
		$else { println('else') }
	}
}
