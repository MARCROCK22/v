import shape

const own = 5

fn main() {
	$match own {
		shape.limit, shape.size { println('size') }
		$else { println('else') }
	}
}
