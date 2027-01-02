struct In {
mut:
	a int
	b [2]int
}

struct P {
mut:
	x  int
	in In
	s  string
}

struct Kept {
mut:
	l   []&P
	i   []&In
	one &P = unsafe { nil }
}

interface Any {
	get() int
}

fn (p P) get() int { return p.x }

fn (p &P) me() &P { return unsafe { p } }

fn (p &P) inner() &In { return unsafe { &p.in } }

fn (mut p P) mme() &P { return unsafe { &p } }

fn (i &In) me() &In { return unsafe { i } }

fn (mut p P) keep(mut k Kept) { k.l << unsafe { &p } }

fn store(mut p P, mut k Kept) { k.l << unsafe { &p } }

fn store2(p &P, mut k Kept) {
	q := unsafe { p }
	k.l << q
}

fn store3(p &P, mut k Kept) { k.one = unsafe { p } }

fn store4(p &P, mut k Kept) { store3(p, mut k) }

fn store5(p &P) Kept { return Kept{ one: unsafe { p } } }

fn store6(p &P) []&P { return [unsafe { p }] }

fn store7(p &P) &In { return unsafe { &p.in } }

fn store8(p &P) &P { return if p.x > 0 { unsafe { p } } else { unsafe { p } } }

fn store9(p &P) (&P, int) { return unsafe { p }, 1 }

fn store10(p &P) ?&P { return unsafe { p } }

fn store11(p &P) fn () int { return fn [p] () int { return p.x } }

fn store12(p &P, mut k Kept) {
	a := [unsafe { p }]
	k.l << a
}

fn store13(p &P) map[string]&P {
	return {
		'a': unsafe { p }
	}
}

fn clob(n int) int {
	mut a := [30]int{}
	for i in 0 .. 30 { a[i] = n + i }
	mut t := 0
	for v in a { t += v }
	return t
}

fn src() P { return P{3, In{4, [5, 6]!}, 'z'} }

fn case_0() {
	ps := [src(), src()]
	mut k := Kept{}
	for i in 0 .. 2 {
		mut v := ps[i]
		v.x += i
		store(mut v, mut k)
		v.x += 10
	}
	clob(1)
	println(k.l.map(it.x))
}

fn case_1() {
	ps := [src(), src()]
	mut k := Kept{}
	for i in 0 .. 2 {
		mut v := ps[i]
		v.x += i
		v.keep(mut k)
		v.x += 10
	}
	clob(1)
	println(k.l.map(it.x))
}

fn case_2() {
	ps := [src(), src()]
	mut k := Kept{}
	for i, v in ps {
		store2(v, mut k)
		store2(&v, mut k)
		clob(i)
	}
	println(k.l.map(it.x))
}

fn case_3() {
	ps := [src()]
	mut k := Kept{}
	for _ in 0 .. 2 {
		mut v := ps[0]
		store4(&v, mut k)
		v.x = 50
	}
	clob(1)
	println(k.one.x)
}

fn case_4() {
	ps := [src()]
	mut l := []Kept{}
	for j in 0 .. 2 {
		mut v := ps[0]
		l << store5(&v)
		v.x = 50 + j
	}
	clob(1)
	println(l.map(it.one.x))
}

fn case_5() {
	ps := [src()]
	mut l := []&P{}
	for j in 0 .. 2 {
		mut v := ps[0]
		l << store6(&v)
		l << store8(&v)
		a, _ := store9(&v)
		l << a
		l << store10(&v) or { &ps[0] }
		l << v.me()
		l << v.mme()
		l << store13(&v)['a'] or { &ps[0] }
		v.x = 50 + j
	}
	clob(1)
	println(l.map(it.x))
}

fn case_6() {
	ps := [src()]
	mut l := []&In{}
	for j in 0 .. 2 {
		mut v := ps[0]
		l << store7(&v)
		l << v.inner()
		l << v.in.me()
		l << &v.in
		v.in.a = 50 + j
		v.in.b[1] = 9 + j
	}
	clob(1)
	println(l.map(it.a))
	println(l.map(it.b[1]))
}

fn case_7() {
	ps := [src()]
	mut l := []Any{}
	for j in 0 .. 2 {
		mut v := ps[0]
		l << v
		l << Any(v)
		v.x = 50 + j
	}
	clob(1)
	for f in l { println(f.get()) }
}

fn case_8() {
	ps := [src()]
	mut k := Kept{}
	for j in 0 .. 2 {
		mut v := ps[0]
		store12(&v, mut k)
		v.x = j
		w := v
		store12(&w, mut k)
	}
	clob(1)
	println(k.l.map(it.x))
}

fn case_9() {
	ps := [src()]
	mut a := ps[0]
	mut r := &a
	r.x = 9
	println(a.x)
	a = P{ x: 11 }
	println(r.x)
	r = &ps[0]
	println(a.x)
	a = ps[0]
	println(a.in.b)
}

fn case_10() {
	mut ps := [src(), src()]
	mut a := ps[0]
	for mut p in ps {
		a = p
		p.x = 70
		println(a.x)
		p.in.b[0] = 8
		a.in.b[1]++
		if a.in.b[1] > 6 { continue }
		p = a
	}
	println(ps)
	println(a)
}

fn case_11() {
	ps := [src(), src()]
	mut a := ps[0]
	b := ps[1]
	a = P{ ...a, x: a.x + 1, in: In{ ...a.in, a: a.in.b[1] } }
	println(a)
	a = if a.x > 1 { b } else { a }
	println(a)
	a.x = 77
	println(b.x)
	t := spawn fn (p P) int { return p.x }(a)
	a.x = 3
	println(t.wait())
}

fn case_12() {
	ps := [src(), src()]
	mut a := ps[0]
	t := spawn fn (p &P) int { return p.x }(&a)
	println(t.wait())
	mut f := [a, a]!
	f[0].x = 2
	a = f[0]
	f[0].x = 5
	println(a.x)
	mut m := {
		'k': a
	}
	a.x = 6
	m['k'].x = 8
	a = m['k']
	m['k'].x = 9
	println(a.x)
}

fn case_13() {
	ps := [src(), src()]
	mut a := ps[0]
	mut sa := a.s
	a.s += 'q'
	println(sa)
	mut o := ?P(a)
	a.x = 100
	if mut g := o {
		g.x++
		println(g.x)
	}
	println(o or { a })
	defer { println(a.x) }
	a.x = 101
}

fn main() {
	case_0()
	case_1()
	case_2()
	case_3()
	case_4()
	case_5()
	case_6()
	case_7()
	case_8()
	case_9()
	case_10()
	case_11()
	case_12()
	case_13()
}
