struct P {
mut:
	x int
	y int
}

struct Q {
mut:
	p P
	l []P
}

type Su = P | int

struct H {
mut:
	s Su
	o ?P
}

fn (mut p P) up() { p.x++ }

fn work(mut p P) int {
	p.x += 5
	return p.x
}

fn look(p &P) int { return p.x }

fn case_0() {
	mut ps := [P{1, 2}, P{3, 4}]
	mut t := []thread int{}
	for p in ps {
		mut v := p
		v.x *= 2
		t << spawn look(&v)
		v.y = 3
	}
	println(t.wait())
}

fn case_1() {
	mut ps := [P{1, 2}, P{3, 4}]
	mut m := map[string]Su{}
	mut v := ps[0]
	m['a'] = v
	v.x = 9
	println(m)
	mut h := H{ s: v, o: v }
	v.x = 10
	println(h)
	h.s = v
	h.o = v
	v.x = 11
	println(h)
}

fn case_2() {
	mut ps := [P{1, 2}, P{3, 4}]
	mut v := ps[0]
	s := Su(v)
	mut l := [Su(v), v]
	v.x = 11
	println(s)
	println(l)
	l[0] = v
	v.x = 12
	println(l)
	l.insert(0, v)
	v.x = 13
	l.prepend(v)
	v.x = 14
	println(l)
}

fn case_3() {
	mut ps := [P{1, 2}, P{3, 4}]
	mut v := ps[0]
	mut l := [v]
	l.insert(0, v)
	v.x = 13
	l.prepend(v)
	v.x = 14
	l << v
	v.up()
	l << v
	v.x++
	println(l)
	mut n := [[v]]
	n[0] << v
	v.x++
	n << [v]
	v.x++
	println(n)
	f := [v, v]!
	v.x++
	println(f)
}

fn case_4() {
	mut qs := [Q{P{1, 2}, [P{3, 4}]}]
	mut q := qs[0]
	q.p.up()
	q.l[0].x = 100
	q.l << P{5, 6}
	println(qs)
	p := q.p
	q.p.x = 55
	println(p)
	q.p = q.l[0]
	q.l[0].x = 7
	println(q)
	qs << q
	q.p.x = 8
	println(qs)
}

fn main() {
	case_0()
	case_1()
	case_2()
	case_3()
	case_4()
}
