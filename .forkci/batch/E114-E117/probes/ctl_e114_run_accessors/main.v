struct Point {
	x int
}

fn main() {
	list := [1, 2]
	table := {
		'a': 1.5
	}
	point := &Point{
		x: 1
	}
	println(typeof(list).element_type{})
	println(typeof(table).key_type{}.len)
	println(typeof(table).value_type{})
	println(typeof(point).pointee_type{}.x)
	println(typeof(list){}.len)
}
