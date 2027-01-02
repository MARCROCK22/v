module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

fn next(n int) Id {
	return Id(n + 1)
}

fn text(x Id) {
	y := x
	println(typeof(x).name)
	println(typeof(y).name)
}

pub fn show() {
	text(Id(1))
	z := next(1)
	println(typeof(z).name)
}
