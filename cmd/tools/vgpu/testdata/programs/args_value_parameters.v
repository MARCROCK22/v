struct Part {
	v [3]int
	k string
}

struct Rec {
mut:
	id   int
	v    [4]int
	part Part
	list []int
}

struct Keep {
mut:
	refs  []&Rec
	recs  []Rec
	slice []int
	part  &Part = unsafe { nil }
}

interface Ider {
	ident() int
}

fn (r Rec) ident() int {
	return r.id
}

type Sum = Rec | int

fn keep_ref(r Rec, mut k Keep) {
	k.refs << &r
}

fn keep_method(r Rec, mut k Keep) {
	r.store(mut k)
}

fn (r &Rec) store(mut k Keep) {
	k.refs << r
}

fn keep_part(r Rec, mut k Keep) {
	k.part = &r.part
}

fn ref_of(r Rec) &Rec {
	return &r
}

fn part_of(r Rec) &Part {
	return &r.part
}

fn as_iface(r Rec) Ider {
	return Ider(r)
}

fn as_iface2(r Rec) Ider {
	return r
}

fn as_sum(r Rec) Sum {
	return r
}

fn as_list(r Rec) []Rec {
	return [r, r]
}

fn as_option(r Rec) ?Rec {
	if r.id < 0 {
		return none
	}
	return r
}

fn as_map(r Rec) map[int]Rec {
	return {
		1: r
	}
}

fn as_closure(r Rec) fn () int {
	return fn [r] () int {
		return r.id + r.v[1]
	}
}

fn pass(r Rec, n int) Rec {
	if n == 0 {
		return r
	}
	return pass(r, n - 1)
}

fn nested(r Rec) Keep {
	mut k := Keep{}
	k.recs << r
	x := r
	k.recs << x
	return k
}

fn mutate(r Rec, mut other Rec) int {
	other.id = 99
	other.v[1] = 98
	return r.id + r.v[1]
}

fn copy_part(r Rec) Part {
	return r.part
}

fn make(i int) Rec {
	return Rec{
		id:   i
		v:    [i, i + 1, i + 2, i + 3]!
		part: Part{
			k: 'k${i}'
		}
		list: [i]
	}
}

fn clobber(n int) int {
	x := [n, n + 1, n + 2, n + 3, n + 4, n + 5, n + 6, n + 7, n + 8, n + 9]!
	return if n > 0 { clobber(n - 1) + x[n % 10] } else { x[0] }
}

fn fill(mut k Keep) []Ider {
	a := make(1)
	keep_ref(a, mut k)
	keep_ref(make(2), mut k)
	keep_method(a, mut k)
	keep_part(make(3), mut k)
	k.refs << ref_of(a)
	k.refs << ref_of(make(4))
	mut l := []Ider{}
	l << as_iface(a)
	l << as_iface(make(5))
	l << as_iface2(make(6))
	l << as_iface2(a)
	return l
}

struct Sums {
	s []Sum
	f fn () int = unsafe { nil }
	g fn () int = unsafe { nil }
	r []Rec
}

fn sums() Sums {
	a := make(11)
	f := as_closure(a)
	g := as_closure(make(12))
	return Sums{
		s: [as_sum(a), as_sum(make(13)), Sum(a)]
		f: f
		g: g
		r: as_list(a)
	}
}

fn main() {
	mut k := Keep{}
	l := fill(mut k)
	all := sums()
	println(clobber(40))
	for x in k.refs {
		println('${x.id} ${x.v} ${x.part.k}')
	}
	println(k.part.k)
	for x in l {
		println(x.ident())
	}
	println(all.s)
	println(all.f() + all.g())
	println(all.r.len + all.r[1].id)
	a := make(20)
	mut b := make(21)
	println(part_of(a).k)
	println(mutate(b, mut b))
	println(b.id)
	o := as_option(a) or { b }
	println(o.id)
	println(as_option(make(-1)) or { a }.id)
	println(as_map(a)[1].v)
	println(pass(a, 5).list)
	n := nested(a)
	println('${n.recs[0].id} ${n.recs[1].v}')
	c := unsafe { n.recs[1] }
	d := (n.recs[0])
	println('${c.id} ${d.v} ${copy_part(c).k}')
	mut t := 0
	for i in 0 .. 300000 {
		e := unsafe { n.recs[i & 1] }
		t += pass(e, 2).id + as_list(e).len
	}
	println(t)
}
