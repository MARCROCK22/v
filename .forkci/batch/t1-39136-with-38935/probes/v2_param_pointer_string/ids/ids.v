module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

fn text(x &Id) {
	println(*x)
	println('${*x}')
	y := *x
	println(y)
}

pub fn show() {
	x := Id(7)
	text(&x)
}
