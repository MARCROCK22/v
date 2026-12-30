struct Inner {
	mut:
	x int
}

struct Doc {
	mut:
	x int
	list []int
	inner Inner
	m map[string]int
}

fn (mut d Doc) move() {
	d.x += 10
}

struct Vec {
	mut:
	x int
	y int
}

fn (a Vec) + (b Vec) Vec {
	return Vec{a.x + b.x, a.y + b.y}
}

fn (a Vec) * (b Vec) Vec {
	return Vec{a.x * b.x, a.y * b.y}
}

fn (mut v Vec) move() {
	v.x += 10
}

fn change(mut o ?Vec) {
	f := fn [mut o] () {
		if o != none {
			o.x = 9
		}
	}
	f()
}

fn change_plain(mut o ?Vec) {
	if o != none {
		o.x = 9
	}
}

fn change_value(mut v Vec) {
	f := fn [mut v] () {
		v.x = 9
	}
	f()
}

fn main() {
	mut a := ?Vec(Vec{
			x: 1
		})
	mut b := ?Vec(Vec{
			x: 1
		})
	mut c := Vec{
		x: 1
	}
	change(mut a)
	change_plain(mut b)
	change_value(mut c)
	x := a or { Vec{} }
	y := b or { Vec{} }
	println('closure of option: ${x.x}, option: ${y.x}, closure of value: ${c.x}')
}
