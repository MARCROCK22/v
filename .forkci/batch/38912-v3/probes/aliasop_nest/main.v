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

type Meters = int

fn (a Meters) + (b Meters) Meters {
	return Meters(int(a) + int(b) + 100)
}

fn (a Meters) * (b Meters) Meters {
	return Meters(int(a) * int(b) + 1000)
}

fn text(o ?Meters) string {
	v := o or { return 'none' }
	return '${int(v)}'
}

fn par(p ?Meters) {
	mut o := p
	g := fn [mut o] () {
		f := fn [mut o] () {
			if o != none {
				o += Meters(2)
				println(int(o))
				o *= Meters(2)
				println(int(o))
				o -= Meters(6)
			}
			println(text(o))
		}
		f()
	}
	g()
}

fn main() {
	mut o := ?Meters(Meters(1))
	par(o)

}
