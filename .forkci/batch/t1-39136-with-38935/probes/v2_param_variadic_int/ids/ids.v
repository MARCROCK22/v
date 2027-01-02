module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

fn text(xs ...Id) {
	println(xs[0])
	for x in xs {
		println('${x}')
	}
}

pub fn show() {
	text(Id(7), Id(8))
}
