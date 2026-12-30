import shape

fn helper() {
	println('helper')
}

fn main() {
	used := 1
	$match 5 {
		shape.limit { helper() }
		shape.size { println('size') }
		$else { println(used) }
	}
}
