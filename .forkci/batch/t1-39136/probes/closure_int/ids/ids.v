module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

pub fn show() {
	x := Id(7)
	f := fn [x] () {
		println(x)
		y := Id(8)
		println('${y}')
	}
	f()
}
