struct Ax1Pt {
mut:
	x int
	y int
	s string
	l []int
}

struct Ax1Box {
mut:
	p Ax1Pt
	r &Ax1Pt = unsafe { nil }
}

fn a1_same(p Ax1Pt) Ax1Pt { return p }

fn a1_sum(p Ax1Pt, q Ax1Pt) int { return p.x * 10 + q.x + p.s.len + q.l.len }

fn a1_nested(p Ax1Pt, n int) int {
	if n == 0 { return p.x }
	return a1_nested(Ax1Pt{ x: p.x + n, s: p.s + 'a' }, n - 1) + p.s.len
}

fn a1_store(mut a []Ax1Pt, p Ax1Pt) {
	a << p
	a << p
	a[a.len - 1].x++
}

fn a1_keep(p Ax1Pt) &Ax1Pt { return &p }

fn a1_holder(p Ax1Pt) Ax1Box { return Ax1Box{ p: p, r: &p } }

fn a1_opt(p Ax1Pt) ?Ax1Pt {
	if p.x < 0 { return none }
	return p
}

fn a1_show(p Ax1Pt) string { return '${p.x}:${p.s}' }

fn a1_change(p Ax1Pt) Ax1Pt {
	mut q := p
	q.x = 99
	q.l << 1
	return q
}

fn a1_clos(p Ax1Pt) fn () int { return fn [p] () int { return p.x } }

fn (p Ax1Pt) plus(q Ax1Pt) Ax1Pt { return Ax1Pt{ x: p.x + q.x, s: p.s + q.s } }

fn a1_vari(p Ax1Pt, more ...Ax1Pt) int {
	mut t := p.x
	for m in more { t = t * 10 + m.x }
	return t
}

fn a1_main() {
	println(a1_same(Ax1Pt{ x: 1, s: 'a' }))
	println(a1_sum(Ax1Pt{ x: 2, s: 'bc' }, Ax1Pt{ x: 3, l: [1, 2] }))
	println(a1_nested(Ax1Pt{ x: 4, s: 'z' }, 5))
	mut a := []Ax1Pt{}
	for i in 0 .. 3 {
		a1_store(mut a, Ax1Pt{ x: i, l: [i] })
		a1_store(mut a, a[i])
	}
	println(a)
	k := a1_keep(Ax1Pt{ x: 5 })
	k2 := a1_keep(Ax1Pt{ x: 6 })
	println(k.x + k2.x * 100)
	h := a1_holder(Ax1Pt{ x: 7 })
	h2 := a1_holder(Ax1Pt{ x: 8 })
	println(h.r.x)
	println(h2.r.x)
	println(a1_opt(Ax1Pt{ x: -1 }) or { a1_same(Ax1Pt{ x: 11 }) })
	println(a1_opt(Ax1Pt{ x: 12 }) or { Ax1Pt{} })
	println(a1_show(Ax1Pt{ x: 1, s: 'q' }) + a1_show(Ax1Pt{ x: 2, s: 'r' }))
	println(a1_change(Ax1Pt{ x: 3, l: [7] }))
	mut fs := []fn () int{}
	for i in 0 .. 3 { fs << a1_clos(Ax1Pt{ x: i }) }
	for f in fs { println(f()) }
	println(a1_sum(a1_same(Ax1Pt{ x: 1 }), Ax1Pt{ x: a1_sum(Ax1Pt{ x: 2 }, Ax1Pt{ x: 3 }) }))
	println(Ax1Pt{ x: 1, s: 'm' }.plus(Ax1Pt{ x: 2, s: 'n' }).plus(Ax1Pt{ x: 3, s: 'o' }))
	println(a1_vari(Ax1Pt{ x: 1 }, Ax1Pt{ x: 2 }, Ax1Pt{ x: 3 }))
	r := [Ax1Pt{ x: 1 }, Ax1Pt{ x: 2 }].map(a1_same(Ax1Pt{ x: it.x * 2 }))
	println(r)
	x := a1_same(Ax1Pt{ x: 21 })
	y := a1_same(Ax1Pt{ x: 22 })
	println(x.x * y.x)
	z := if a1_sum(Ax1Pt{ x: 1 }, Ax1Pt{ x: 1 }) > 3 {
		a1_same(Ax1Pt{ x: 31 })
	} else {
		a1_same(Ax1Pt{ x: 32 })
	}
	w := a1_same(Ax1Pt{ x: 33 })
	println(z)
	println(w)
}

struct Ax2Nd {
mut:
	k int
	v string
	p Ax2Ps
}

struct Ax2Ps {
	a int
	b int
}

struct Ax2Tr {
mut:
	n []Ax2Nd
}

fn (mut t Ax2Tr) add(n Ax2Nd) int {
	if n.v.len > 3 { return t.canon(n) }
	id := t.n.len
	t.n << n
	return id
}

fn (mut t Ax2Tr) canon(n Ax2Nd) int {
	mut c := n
	c.v = c.v[..2]
	return t.add(c)
}

fn (n Ax2Nd) with(p Ax2Ps) Ax2Nd { return Ax2Nd{ ...n, p: p } }

fn (t &Ax2Tr) get(n Ax2Nd, i int) int { return t.peek(&n, i) }

fn (t &Ax2Tr) peek(n &Ax2Nd, i int) int { return n.k + t.n[i].k }

fn a2_lastn(mut t Ax2Tr, n Ax2Nd) {
	t.n[0] = n
	t.n[0].k = 1000
	println(n)
}

fn a2_main() {
	mut t := Ax2Tr{}
	for i in 0 .. 4 {
		t.add(Ax2Nd{ k: i, v: 'abcdef'[i..], p: Ax2Ps{i, i + 1} })
		t.add(Ax2Nd{ k: i * 10 }.with(Ax2Ps{ a: i }))
	}
	println(t)
	println(t.get(Ax2Nd{ k: 5 }, 2))
	println(t.get(t.n[3], 2))
	a2_lastn(mut t, t.n[0])
	a2_lastn(mut t, Ax2Nd{ k: 77, v: 'x' })
	println(t.n[0])
	x := t.add(Ax2Nd{ k: t.add(Ax2Nd{ k: t.add(Ax2Nd{ k: 1 }) }) })
	println(x)
	println(t.n.last())
	b := &t.n[1]
	println(t.get(*b, 1))
	println(t.get(b, 1))
}

type Ax3Any = Ax3Ps | int

interface Sh {
	a() int
}

struct Ax3Ps {
	x int
	y string
}

fn (p Ax3Ps) a() int { return p.x }

fn a3_toany(p Ax3Ps) Ax3Any { return p }

fn a3_tosh(p Ax3Ps) Sh { return p }

fn a3_toopt(p Ax3Ps) ?Ax3Ps { return p }

fn a3_res(p Ax3Ps) !(Ax3Ps, int) { return p, 4 }

fn a3_tomap(p Ax3Ps) map[string]Ax3Ps {
	return {
		'a': p
		'b': Ax3Ps{1, 'k'}
	}
}

fn a3_toarr(p Ax3Ps) []Ax3Ps { return [p, p] }

fn a3_tofix(p Ax3Ps) [2]Ax3Ps { return [p, p]! }

fn a3_arg(s Sh) int { return s.a() }

fn a3_via(p Ax3Ps) int { return a3_arg(p) }

fn a3_cond(p Ax3Ps, c bool) Ax3Ps { return if c { p } else { Ax3Ps{9, 'n'} } }

fn a3_mat(p Ax3Ps, c int) Ax3Ps {
	return match c {
		1 { p }
		else { Ax3Ps{8, 'm'} }
	}
}

fn a3_main() ! {
	a := a3_toany(Ax3Ps{1, 'a'})
	a2 := a3_toany(Ax3Ps{2, 'b'})
	println(a)
	println(a2)
	s := a3_tosh(Ax3Ps{3, 'c'})
	s2 := a3_tosh(Ax3Ps{4, 'd'})
	println(s.a() * s2.a())
	o := a3_toopt(Ax3Ps{5, 'e'}) or { return }
	o2 := a3_toopt(Ax3Ps{6, 'f'}) or { return }
	println(o)
	println(o2)
	q, n := a3_res(Ax3Ps{7, 'g'})!
	q2, _ := a3_res(Ax3Ps{8, 'h'})!
	println(q)
	println(q2)
	println(n)
	m := a3_tomap(Ax3Ps{9, 'i'})
	m2 := a3_tomap(Ax3Ps{10, 'j'})
	println(m)
	println(m2)
	println(a3_toarr(Ax3Ps{11, 'k'}))
	println(a3_tofix(Ax3Ps{12, 'l'}))
	println(a3_via(Ax3Ps{13, 'm'}))
	println(a3_arg(Ax3Ps{14, 'n'}))
	c := a3_cond(Ax3Ps{16, 'p'}, true)
	c2 := a3_cond(Ax3Ps{17, 'q'}, true)
	println(c)
	println(c2)
	d := a3_mat(Ax3Ps{18, 'r'}, 1)
	d2 := a3_mat(Ax3Ps{19, 's'}, 1)
	println(d)
	println(d2)
}

fn main() {
	a1_main()
	a2_main()
	a3_main() or { panic(err) }
}
