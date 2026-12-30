const own = 5

struct Local {
	size int
}

fn main() {
	shape := Local{5}
	$match own {
		shape.size { println('then') }
		$else { println('else') }
	}
	println(shape.size)
}
