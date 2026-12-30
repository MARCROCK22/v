struct Point {
	x int
}

fn main() {
	struct Local {
		point Point
		count int
	}

	$for field in Local.fields {
		$if field.typ is Point {
			println('point ${field.name}')
		} $else {
			println('other ${field.name}')
		}
	}
	println(Local{}.count)
}
