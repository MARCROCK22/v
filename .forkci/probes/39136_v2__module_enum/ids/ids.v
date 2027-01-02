module ids

pub enum Id {
	red
	blue
}

pub fn show() {
	x := Id.blue
	println(x)
	println('${x}')
	y := unsafe { Id(1) }
	println(y)
}
