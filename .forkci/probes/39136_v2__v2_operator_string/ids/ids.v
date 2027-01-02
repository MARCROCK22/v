module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

fn next(n int) Id {
	return Id(n + 1)
}

pub fn show() {
	x := Id(7)
	y := x + Id(1)
	println(y)
	z := next(1) * Id(3)
	println('${z}')
	mut w := x
	w += Id(4)
	println(w)
	w++
	println(w)
}
