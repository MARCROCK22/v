module users

import ids { Id }

pub fn show() {
	x := Id(7)
	println(x)
	println('${x}')
	println(Id(8))
}
