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
	a := typeof(list).element_type{}
	b := typeof(table).key_type{}
	c := typeof(table).value_type{}
	d := typeof(point).pointee_type{}
	e := typeof(list){}
	f := [typeof(list).element_type{}, 4]
	println('${a} ${b} ${c} ${d} ${e} ${f}')
}
