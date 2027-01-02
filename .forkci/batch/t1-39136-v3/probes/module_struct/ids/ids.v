module ids

pub struct Id {
pub:
	x int
}

pub fn (i Id) str() string {
	return 'struct ${i.x}'
}

pub fn show() {
	x := Id{
		x: 7
	}
	println(x)
	println(Id{8})
	println('${x}')
}
