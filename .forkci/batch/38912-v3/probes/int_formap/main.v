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

fn text(o ?int) string {
	v := o or { return 'none' }
	return '${v}'
}

fn main() {
	mut all := {
		'k': ?int(3)
	}
	for _, mut o in all {
		if o != none {
			o += 7
			println(o + 100)
			o -= 1
			o *= 4
			o /= 3
			o %= 5
			o <<= 3
			o |= 1
			o ^= 2
			o &= 31
			o >>= 1
			println(o)
		}
	}
	for _, o in all {
		println(text(o))
	}

}
