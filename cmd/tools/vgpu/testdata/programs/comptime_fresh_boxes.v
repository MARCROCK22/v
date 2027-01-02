struct Fx1P {
mut:
	a int
	b string
}

struct Fx1N {
mut:
	id int
	p  Fx1P
	q  []int
}

fn f1_mk(i int) Fx1N { return Fx1N{ id: i, p: Fx1P{i, 'x${i}'} } }

fn f1_main() {
	mut a := []Fx1N{}
	mut l := Fx1N{ id: 5, p: Fx1P{1, 'l'} }
	for i in 0 .. 5 {
		a << Fx1N{ id: i, p: Fx1P{ a: i, b: '${i}' } }
		a << f1_mk(i)
		a << l
		l.id++
		l.p.b += '!'
	}
	println(a)
	a[0] = a[1]
	a[1].id = 99
	a[2].p = a[3].p
	a[3].p.a = 77
	println(a[1])
	a << a[0]
	a[0].id = -1
	println(a.last())
	l = a[1]
	a[1].p.b = 'z'
	println(l)
}

struct Fx2P {
mut:
	a int
	b string
}

struct Fx2N {
mut:
	id int
	p  Fx2P
}

fn f2_add(mut a []Fx2N, n Fx2N) {
	a << n
	a[a.len - 1].id++
	mut m := n
	m.id = 50
	m.p.a = 9
	a << m
	println(n)
}

fn f2_set(mut t Fx2N, n Fx2N) {
	t = n
	t.id = 1
	t.p = Fx2P{ ...n.p, a: 4 }
	println(n)
}

fn f2_main() {
	mut a := []Fx2N{}
	n := Fx2N{1, Fx2P{2, 'n'}}
	f2_add(mut a, n)
	println(a)
	f2_set(mut a[0], a[1])
	println(a)
	f2_set(mut a[1], n)
	println(a)
	println(n)
}

struct Fx3P {
mut:
	a int
	b int
}

struct Fx3N {
mut:
	p Fx3P
	o Fx3P
}

fn f3_bump(mut p Fx3P) int {
	p.a += 10
	return p.a
}

fn f3_main() {
	mut p := Fx3P{1, 2}
	mut n := Fx3N{ p: p, o: Fx3P{3, 4} }
	p.a = 7
	println(n)
	mut xs := [Fx3P{1, 1}, Fx3P{2, 2}]
	xs[f3_bump(mut p) % 2] = p
	println(xs)
	println(p)
	mut m := Fx3N{ p: p }
	m.o = m.p
	m.p.a = 0
	println(m)
	m.p = xs[0]
	xs[0].b = 5
	println(m)
	mut c := xs[1]
	c.a = 100
	println(xs)
	d := c
	c.a++
	println(d)
	println(c)
	mut e := c
	e.b = 8
	println(c)
	println(e)
}

struct Fx4P {
mut:
	a int
	b int
}

struct Fx4N {
mut:
	p Fx4P
	o ?Fx4P
	s []Fx4P
}

fn f4_main() {
	mut x := Fx4P{1, 2}
	v := if x.a > 0 { Fx4P{5, 6} } else { x }
	mut w := if x.a > 5 { Fx4P{5, 6} } else { x }
	w.a = 9
	println(x)
	println(v)
	println(w)
	mut xs := []Fx4P{}
	xs << if x.a > 0 { x } else { Fx4P{0, 0} }
	x.a = 44
	xs << if x.a > 50 { Fx4P{0, 0} } else { x }
	x.a = 45
	println(xs)
	xs[0] = if x.a > 50 { Fx4P{0, 0} } else { x }
	x.b = 3
	println(xs)
	mut mm := map[string]Fx4P{}
	mm['a'] = x
	x.a = 2
	mm['b'] = Fx4P{7, 7}
	println(mm)
	xs << mm['a'] or { Fx4P{8, 8} }
	xs << mm['zz'] or { Fx4P{8, 8} }
	println(xs)
	mut n := Fx4N{ p: mm['b'] or { x }, o: Fx4P{1, 1}, s: [x, Fx4P{2, 2}, xs[0]] }
	x.a = 1000
	xs[0].a = 1000
	println(n)
}

struct Hx1P {
mut:
	a int
	b int
}

struct Hx1R {
mut:
	p &Hx1P
	q Hx1P
}

fn h1_main() {
	mut p := &Hx1P{1, 2}
	mut r := Hx1R{ p: p, q: *p }
	p.a = 9
	println(r.p.a)
	println(r.q)
	mut ys := []Hx1P{}
	ys << *p
	p.a = 11
	println(ys)
	ys << r.q
	r.q.a = 70
	println(ys)
	ys << p
	println(ys)
}

struct Hx2P {
mut:
	a int
	b int
}

fn h2_main() {
	mut ys := [Hx2P{1, 2}, Hx2P{3, 4}]
	mut slot := unsafe { &ys[0] }
	x := Hx2P{6, 6}
	unsafe { *slot = x }
	slot.a = 8
	println(x)
	println(ys)
	mut z := *slot
	z.a = 1
	println(ys)
	println(z)
	unsafe { *slot = ys[1] }
	slot.b = 77
	println(ys)
}

fn main() {
	f1_main()
	f2_main()
	f3_main()
	f4_main()
	h1_main()
	h2_main()
}
