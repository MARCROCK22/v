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

fn text(o ?map[string]string) string {
	v := (o or { return 'none' }).clone()
	return '${v}'
}

fn main() {
	mut all := [?map[string]string({
				'a': 'a'
			})]
	for mut o in all {
		if o != none {
			o['a'] += 'x'
			o['n'] += 'y'
			println(o['a'])
		}
	}
	println(text(all[0]))

}
