module ids

pub type Id = string

pub fn (i Id) str() string {
	return 't ' + string(i)
}

pub fn show() {
	x := Id('x')
	println(x)
	println('${x}')
}
