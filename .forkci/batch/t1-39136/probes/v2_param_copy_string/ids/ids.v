module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

fn text(x Id, y Id) string {
	a := x
	b := a
	c := y
	return '${b} ${c} ${a.str()}'
}

pub fn show() {
	println(text(Id(7), Id(8)))
}
