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

fn elems[T](x []T) string {
	return '${T.name}:${x}'
}

fn pick[T](x T) string {
	return '${T.name}:${x}'
}

fn vals[T](x map[string]T) string {
	return '${T.name}:${x}'
}

fn text(o ?int) string {
	v := o or { return 'none' }
	return '${v}'
}

fn main() {
	mut o := ?int(3)
	f := fn [mut o] () {
		if o == none {
			return
		}
		println(elems([o]))
		println(elems([o, 4]))
		println(pick(o))
		println(vals({
					'a': o
				}))
		println(text(o))
	}
	f()

}
