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

fn text(o ?i64) string {
	v := o or { return 'none' }
	return '${v}'
}

fn main() {
	mut o := ?i64(1)
	f := fn [mut o] () {
		if o == none {
			return
		}
		k := 5
		o += k
		o += i64(4)
		println(o)
		println(text(o))
	}
	f()

}
