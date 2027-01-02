struct Lx1Pt {
mut:
	a int
	b int
	s string
	l []int
	f [3]int
}

struct Lx1Nn {
mut:
	p Lx1Pt
	q &Lx1Pt = unsafe { nil }
}

interface Sh {
	geta() int
}

fn (p Lx1Pt) geta() int { return p.a }

type Lx1Any = Lx1Pt | int

fn (p &Lx1Pt) me() &Lx1Pt { return unsafe { p } }

fn (mut p Lx1Pt) inc() { p.a++ }

fn (p Lx1Pt) val() Lx1Pt { return p }

fn l1_ret(i int) Lx1Pt {
	x := Lx1Pt{ a: i }
	return x
}

fn l1_retm(i int) Lx1Pt {
	mut x := Lx1Pt{ a: i, l: [i] }
	x.inc()
	x.f[1] = 5
	return x
}

fn l1_refd(i int) &Lx1Pt {
	x := Lx1Pt{ a: i }
	return &x
}

fn l1_opt(i int) ?Lx1Pt {
	x := Lx1Pt{ a: i }
	if i == 0 { return none }
	return x
}

fn l1_two(i int) (Lx1Pt, Lx1Pt) {
	x := Lx1Pt{ a: i }
	y := Lx1Pt{ a: i + 1 }
	return x, y
}

fn l1_arr(i int) []Lx1Pt {
	x := Lx1Pt{ a: i }
	return [x, x]
}

fn l1_mp(i int) map[string]Lx1Pt {
	x := Lx1Pt{ a: i }
	return {
		'k': x
	}
}

fn l1_sh(i int) Sh {
	x := Lx1Pt{ a: i }
	return x
}

fn l1_sh2(i int) Sh {
	mut x := Lx1Pt{ a: i }
	x.a++
	return Sh(x)
}

fn l1_anyv(i int) Lx1Any {
	x := Lx1Pt{ a: i }
	return x
}

fn l1_clo(i int) fn () int {
	x := Lx1Pt{ a: i }
	return fn [x] () int { return x.a }
}

fn l1_nest(i int) Lx1Nn {
	x := Lx1Pt{ a: i }
	return Lx1Nn{ p: x, q: &x }
}

fn l1_meth(i int) &Lx1Pt {
	x := Lx1Pt{ a: i }
	return x.me()
}

fn l1_rec(i int) int {
	x := Lx1Pt{ a: i }
	if i == 0 { return 0 }
	n := l1_rec(i - 1)
	return n * 2 + x.a
}

fn l1_loopy() []Lx1Pt {
	mut o := []Lx1Pt{}
	mut refs := []&Lx1Pt{}
	for i in 0 .. 3 {
		mut x := Lx1Pt{ a: i, f: [1, 2, 3]! }
		o << x
		x.a += 10
		x.f[0] = i
		o << x
		y := x
		x.a = 0
		o << y
		refs << &Lx1Pt{ a: i }
	}
	o << *refs[1]
	return o
}

fn l1_sp(i int) int {
	x := Lx1Pt{ a: i }
	t := spawn x.val()
	return t.wait().a
}

fn l1_sw() (int, int) {
	mut x := Lx1Pt{ a: 1 }
	mut y := Lx1Pt{ a: 2 }
	x, y = y, x
	return x.a, y.a
}

fn l1_cond(c bool) Lx1Pt {
	x := if c { Lx1Pt{ a: 1 } } else { Lx1Pt{ a: 2 } }
	y := x
	return y
}

fn l1_def() int {
	mut x := Lx1Pt{ a: 1 }
	defer { println(x) }
	x.a = 7
	return x.a
}

fn l1_main() {
	println(l1_ret(1))
	println(l1_ret(2))
	r1 := l1_retm(3)
	r2 := l1_retm(4)
	println(r1)
	println(r2)
	a := l1_refd(5)
	b := l1_refd(6)
	println(a.a * b.a)
	o := l1_opt(7) or { Lx1Pt{} }
	o2 := l1_opt(0) or { Lx1Pt{ a: -1 } }
	println(o)
	println(o2)
	c, d := l1_two(8)
	c2, d2 := l1_two(18)
	println(c.a + d.a * 100)
	println(c2.a + d2.a * 100)
	println(l1_arr(9))
	println(l1_mp(10))
	s := l1_sh(11)
	s2 := l1_sh2(12)
	s3 := l1_sh(13)
	println(s.geta())
	println(s2.geta())
	println(s3.geta())
	e := l1_anyv(14)
	e2 := l1_anyv(15)
	println(e)
	println(e2)
	f := l1_clo(16)
	f2 := l1_clo(17)
	println(f() + f2() * 100)
	n := l1_nest(18)
	n2 := l1_nest(19)
	println(n.q.a)
	println(n2.q.a)
	println(n.p)
	m := l1_meth(20)
	m2 := l1_meth(21)
	println(m.a * 100 + m2.a)
	println(l1_rec(10))
	println(l1_loopy())
	println(l1_sp(22))
	p1, p2 := l1_sw()
	println(p1)
	println(p2)
	println(l1_cond(true))
	println(l1_cond(false))
	println(l1_def())
}

struct Lx2Pt {
mut:
	a int
	b int
	s string
	l []int
	f [3]int
}

struct Lx2Nn {
mut:
	p Lx2Pt
	n int
}

fn l2_use(x Lx2Pt) int { return x.a + x.f[1] }

fn l2_sets(mut p Lx2Pt, i int) {
	p = Lx2Pt{ a: i }
	q := p
	p = Lx2Pt{ a: q.a + 1 }
}

fn l2_main() {
	mut x := Lx2Pt{ a: 1 }
	y := x
	x = Lx2Pt{ a: 2 }
	z := x
	x = y
	println(x)
	println(y)
	println(z)
	x = Lx2Pt{ a: l2_use(x), f: [1, 2, 3]! }
	println(x)
	x = Lx2Pt{ ...x, a: l2_use(x) }
	println(x)
	mut q := if x.a > 2 { Lx2Pt{ a: 9 } } else { y }
	w := q
	q = Lx2Pt{ a: 10 }
	println(w)
	println(q)
	mut r := y
	r = z
	println(y)
	println(r)
	l2_sets(mut r, 5)
	println(r)
	println(z)
	mut xs := [x, y, z]
	mut ix := 0
	xs[ix] = Lx2Pt{ a: 30 }
	xs[ix + 1] = xs[ix + 2]
	xs[2].a = 0
	k := xs[0]
	xs[0] = Lx2Pt{ a: 31 }
	println(k)
	println(xs)
	for i in 0 .. 3 {
		xs[i] = x
		xs[i].a = i
		x = Lx2Pt{ a: i * 2 }
	}
	println(xs)
	println(x)
	mut nn := Lx2Nn{ p: x }
	nn.p = Lx2Pt{ a: 50 }
	nn = Lx2Nn{ p: nn.p, n: 4 }
	mut mm := nn
	nn = Lx2Nn{ n: 5 }
	println(mm)
	println(nn)
	mm = nn
	nn.n = 7
	println(mm)
	c := fn [x] () int { return x.a }
	x = Lx2Pt{ a: 99 }
	println(c())
	xs << x
	x = Lx2Pt{}
	println(xs.last())
	a, b := xs[0], xs[1]
	xs[0], xs[1] = b, a
	println(xs)
	x, r = r, x
	println(x)
	println(r)
	mut o := ?Lx2Pt(none)
	o = Lx2Pt{ a: 3 }
	println(o)
}

struct Lx3Pt {
mut:
	a int
	s string
	l []int
}

struct Lx3Em {
	Lx3Pt
mut:
	z int
}

union Un {
	a int
	b u8
}

struct Lx3Hu {
mut:
	u Un
	k int
}

fn l3_mk(i int) Lx3Pt { return Lx3Pt{ a: i } }

fn l3_idx(mut n []int) int {
	n << 1
	return n.len - 1
}

fn l3_main() {
	mut xs := [Lx3Pt{}, Lx3Pt{}]
	mut n := []int{}
	xs[l3_idx(mut n)] = Lx3Pt{ a: 5 }
	xs[l3_idx(mut n)] = Lx3Pt{}
	xs[0].l << 1
	println(xs)
	i := 1
	xs[i] = Lx3Pt{ a: 2 }
	xs[i - 1] = Lx3Pt{ a: 1, s: 'q' }
	xs[i] = l3_mk(4)
	println(xs)
	mut a := Lx3Pt{}
	mut b := a
	a = Lx3Pt{ a: 1 }
	b = a
	a = Lx3Pt{}
	a.a = 9
	println(a)
	println(b)
	a = l3_mk(7)
	b = a
	b.a++
	println(a)
	mut e := Lx3Em{}
	e.a = 4
	e = Lx3Em{ z: 3 }
	f := e
	e = Lx3Em{}
	e.a = 1
	println(f)
	println(e)
	mut h := Lx3Hu{}
	h.k = 1
	mut h2 := h
	h = Lx3Hu{ k: 5 }
	h2 = Lx3Hu{}
	println(h.k + h2.k)
	mut ms := map[string]Lx3Pt{}
	ms['a'] = Lx3Pt{ a: 1 }
	ms['a'] = Lx3Pt{}
	ms['b'] = a
	ms['b'].a++
	println(ms)
	println(a)
	mut grid := [][]Lx3Pt{len: 2, init: []Lx3Pt{len: 2}}
	grid[i][0] = Lx3Pt{ a: 8 }
	grid[0][i] = grid[i][0]
	grid[i][0].a = 3
	println(grid)
	mut fx := [2]Lx3Pt{}
	fx[i] = Lx3Pt{ a: 6 }
	fx[0] = fx[1]
	fx[1] = Lx3Pt{}
	println(fx)
	for k in 0 .. 3 {
		mut w := Lx3Pt{}
		w.a += k
		w = Lx3Pt{ a: w.a + 1 }
		a = w
		w.a = 50
	}
	println(a)
}

fn main() {
	l1_main()
	l2_main()
	l3_main()
}
