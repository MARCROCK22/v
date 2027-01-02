struct P {
mut:
	x int
	y [3]int
	s string
}

struct Q {
mut:
	p  P
	ps []P
	n  int
}

fn (p P) val() P {
	return p
}

fn (p &P) ptr() &P {
	return p
}

fn (mut p P) inc() {
	p.x++
}

fn keep(p P, mut out []P) {
	out << p
}

fn first(ps []P) P {
	p := ps[0]
	return p
}

fn rec(n int, ps []P) int {
	mut p := ps[n % ps.len]
	p.x += n
	if n == 0 {
		return p.x
	}
	r := rec(n - 1, ps)
	return r + p.x
}

fn ret(ps []P, i int) !P {
	p := ps[i]
	defer {
		println('defer ${p.x}')
	}
	for q in ps {
		if q.x == 2 {
			return p
		}
	}
	return error('x')
}

fn main() {
	mut q := Q{
		ps: [P{1, [1, 2, 3]!, 'a'}, P{2, [4, 5, 6]!, 'b'}, P{3, [7, 8, 9]!, 'c'}]
	}
	a := q.ps[0]
	mut b := q.ps[1]
	b.x = 20
	b.y[1] = 50
	q.ps[0].x = 9
	println('${a.x} ${b.x} ${b.y} ${q.ps[1].x} ${q.ps[1].y}')
	c := b
	b.inc()
	println('${c.x} ${b.x}')
	q.ps[2] = b
	b.x = 0
	println(q.ps[2].x)
	q.ps << b
	q.ps << q.ps[0]
	b.x = 100
	println(q.ps.map(it.x))
	q.p = q.ps[2]
	q.ps[2].x = -1
	println(q.p.x)
	mut out := []P{}
	for i, p in q.ps {
		if i == 1 {
			continue
		}
		out << p
		keep(p, mut out)
		f := fn [p] () int {
			return p.x
		}
		println(f())
	}
	println(out.map(it.x))
	mut all := []P{}
	for i in 0 .. 3 {
		mut t := q.ps[i]
		t.x += i
		all << t
		t = P{
			x: 7
		}
		t.y[0]++
		all << t
		u := t.val()
		t.x = 8
		all << u
		println(t.ptr().x)
	}
	println(all.map(it.x))
	println(first(q.ps))
	println(rec(5, q.ps))
	println((ret(q.ps, 0) or { P{} }).x)
	println((ret(q.ps, 2) or { P{} }).x)
	mut w := q.ps[0]
	w, b = b, w
	println('${w.x} ${b.x}')
	m := {
		'k': w
	}
	w.x = 3
	println(m['k'].x)
	arr := [w, w]!
	w.x = 4
	println('${arr[0].x} ${w == arr[1]}')
	o := ?P(w)
	w.x = 5
	if g := o {
		println(g.x)
	}
	z := if w.x == 5 { w } else { b }
	w.x = 6
	println(z.x)
	v := q.p
	q.p.y[0] = 77
	println('${v.y} ${q.p.y}')
	q.ps[0] = q.ps[1]
	q.ps[1].x = 55
	println(q.ps.map(it.x))
	h := spawn fn (p P) int {
		return p.x
	}(w)
	println(h.wait())
}
