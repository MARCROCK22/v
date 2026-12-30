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

fn text(o ?[]Vec) string {
	v := o or { return 'none' }
	return '${v.map(it.x)}'
}

fn par(p ?[]Vec) {
	mut o := p
	g := fn [mut o] () {
		f := fn [mut o] () {
			if o != none {
				o[0].x = 5
				o[1].x++
				o << Vec{
					x: 9
				}
				o[0].move()
				println(o.len)
			}
			println(text(o))
		}
		f()
	}
	g()
}

fn main() {
	mut o := ?[]Vec([Vec{
				x: 1
			}, Vec{
				x: 2
			}])
	par(o)

}
