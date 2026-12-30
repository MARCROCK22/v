module other

pub enum Item {
	green
	red
}

pub fn show[T](x T) {
	println(x)
	println('${x}')
	y := x
	println(y)
}

pub fn show_list[T](xs []T) {
	println(xs)
	println('${xs}')
	for x in xs {
		println(x)
	}
}
