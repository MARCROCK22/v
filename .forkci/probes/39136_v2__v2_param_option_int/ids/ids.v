module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

fn text(x ?Id) {
	if y := x {
		println(y)
		println('${y}')
	}
	z := x or { Id(1) }
	println(z)
}

pub fn show() {
	text(Id(7))
	text(none)
}
