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

fn text(o ?[]int) string {
	v := o or { return 'none' }
	return '${v}'
}

fn par(p ?[]int) {
	mut o := p
	g := fn [mut o] () {
		f := fn [mut o] () {
			if o != none {
				o.sort()
				o.insert(0, 5)
				println(o.pop())
				o.delete(1)
				o.prepend(0)
				o.trim(2)
				o << [7, 8]
				o.reverse_in_place()
				println(o.len)
			}
			println(text(o))
		}
		f()
	}
	g()
}

fn main() {
	mut o := ?[]int([3, 1, 2])
	par(o)

}
