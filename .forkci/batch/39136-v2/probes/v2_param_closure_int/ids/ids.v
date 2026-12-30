module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}


pub fn show() {
	f := fn (x Id) string {
		y := x
		return '${x} ${y}'
	}
	println(f(Id(7)))
	g := fn (mut x Id) {
		x = Id(8)
		println(x)
	}
	mut z := Id(1)
	g(mut z)
	h := fn [z] (x Id) string {
		return '${z} ${x}'
	}
	println(h(Id(9)))
}
