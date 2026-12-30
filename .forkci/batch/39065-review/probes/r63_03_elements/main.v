struct Point {
	x int
}

fn main() {
	list := [Point{}]
	i := 0
	$for field in list[0].fields {
		println(field.name)
	}
	$for field in list[i].fields {
		println(field.name)
	}
	$for field in list[i + 0].fields {
		println(field.name)
	}
	println(list)
	println(i)
}
