import m

fn check(size m.Shape, items ?int) {
	if size is m.Circle {
		println(m.Box{}.v)
		println(size.r)
	}
	if items != none {
		println(m.Box{}.v)
		println(items)
	}
}

fn main() {
	check(m.Circle{}, 8)
}
