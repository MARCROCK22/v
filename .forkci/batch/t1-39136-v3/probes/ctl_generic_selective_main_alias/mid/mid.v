module mid

import other { Id }

pub fn show[T](x T) {
	y := x
	println('${x} ${y}')
}

pub fn own() {
	x := Id(7)
	println(x)
}
