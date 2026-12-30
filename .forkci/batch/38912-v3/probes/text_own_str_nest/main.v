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

struct Tag {
	n int
}

fn (t Tag) str() string {
	return 'tag ${t.n}'
}

fn text(o ?Tag) string {
	return if o == none { 'none' } else { 'some' }
}

fn par(p ?Tag) {
	mut o := p
	g := fn [mut o] () {
		f := fn [mut o] () {
			if o != none {
				println(o.str())
			}
			println(text(o))
		}
		f()
	}
	g()
}

fn main() {
	mut o := ?Tag(Tag{
			n: 3
		})
	par(o)

}
