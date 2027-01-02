module ids

pub type Id = int

pub fn show() {
	x := Id(7)
	println(x)
	println('${x}')
	println(Id(8))
}
