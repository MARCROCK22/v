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

struct Box {
	mut:
	n ?int
	s ?string
	v ?Vec
}

fn (mut b Box) add() {
	if b.n != none {
		b.n += 5
	}
}

fn main() {
	mut b := Box{
		n: 1
		s: 'a'
		v: Vec{1, 2}
	}
	if b.n != none {
		b.n += 2
		println(b.n + 10)
	}
	if b.s != none {
		b.s += 'b'
		println(b.s.len)
	}
	if b.v != none {
		b.v += Vec{1, 1}
		println(b.v.x)
	}
	b.add()
	mut p := &b
	if p.n != none {
		p.n *= 2
	}
	f := fn [mut b] () {
		if b.n != none {
			b.n += 1
			println(b.n)
		}
	}
	f()
	v := b.v or { Vec{} }
	println('${b.n or { 0 }} ${b.s or { '' }} ${v.y}')
}
