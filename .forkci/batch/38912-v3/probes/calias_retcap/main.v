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

type Num = int

fn text(o ?Num) string {
	v := o or { return 'none' }
	return '${int(v)}'
}

fn main() {
	mut o := ?Num(3)
	f := fn [mut o] () {
		if o == none {
			return
		}
		o += Num(4)
		println(int(o))
		println(text(o))
	}
	f()

}
