module keys

import ids

pub type Id = f64

pub fn (i Id) str() string {
	return 'keys(${f64(i)})'
}

fn text(x ids.Id, y Id) string {
	a := x
	b := y
	return '${x} ${y} ${a} ${b}'
}

pub fn show() {
	x := ids.make()
	println(x)
	println(text(x, Id(1.5)))
}
