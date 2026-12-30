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

type Name = string

fn (a Name) + (b Name) Name {
	return Name(string(a) + '-' + string(b))
}

fn text(o ?Name) string {
	v := o or { return 'none' }
	return string(v)
}

fn par(p ?Name) {
	mut o := p
	g := fn [mut o] () {
		f := fn [mut o] () {
			if o != none {
				o += Name('b')
				println(string(o))
			}
			println(text(o))
		}
		f()
	}
	g()
}

fn main() {
	mut o := ?Name(Name('a'))
	par(o)

}
