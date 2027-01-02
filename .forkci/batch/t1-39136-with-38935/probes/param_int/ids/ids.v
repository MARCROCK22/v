module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

fn text(x Id) {
	println(x)
	println('${x}')
}

fn change(mut x Id) {
	x = Id(9)
	println('${x}')
}

pub fn show() {
	text(Id(7))
	mut x := Id(8)
	change(mut x)
}
