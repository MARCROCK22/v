struct P {
mut:
	x int = 2 * 3
	y []int
	z string = 'a'
}

struct Q {
mut:
	p P
	k P = P{
		x: 50
	}
	i int = 4
}

struct R {
	Q
mut:
	l Q
	f [2]P
}

fn main() {
	mut a := []P{len: 3}
	println(a)
	a[0].y << 1
	a[1].x = 9
	println(a)
	mut b := []Q{len: 2, cap: 5}
	println(b)
	b[0].p.y << 4
	b[1].k.y << 5
	println(b)
	mut c := [2]Q{}
	c[0].k.z = 'n'
	println(c)
	unsafe { a.grow_len(2) }
	a[3].x = 7
	println(a[0..3])
	mut r := R{ k: P{ z: 'q' } }
	r.l.p.x = -1
	r.f[1].y << 8
	println(r)
	println(R{ l: Q{ p: a[0] } })
	mut m := map[string]R{}
	m['a'] = r
	r.f[0].x = -8
	println(m)
	i, j := 1, 0
	a[i + j] = a[i - 1]
	a[0].x = 77
	println(a[0..2])
	mut w := a[1]
	w.x = 3
	a[i + j + 1] = w
	w.y << 9
	println(a[0..3])
}
