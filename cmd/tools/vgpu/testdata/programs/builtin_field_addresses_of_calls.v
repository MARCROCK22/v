enum Ee {
	a
	b
}

struct S {
	e Ee
	n [3]int
mut:
	x int
	s string
	l []int
	i In
	p &In = unsafe { nil }
	m map[string]int
}

struct In {
mut:
	v f64
	w u8
}

fn (s &S) me() &S {
	return s
}

fn get(s &S) &S {
	return s
}

fn main() {
	mut inner := &In{1.5, 2}
	mut s := &S{
		x: 4
		s: 'hey'
		l: [1, 2]
		i: In{2.5, 3}
		p: inner
	}
	mut a := &get(s).x
	unsafe {
		*a = 11
	}
	println(s.x)
	mut f := &get(s).i.v
	unsafe {
		*f = 7.5
	}
	println(s.i)
	g := &s.me().p.w
	inner.w = 77
	println(*g)
	h := &get(s).me().i
	s.i.w = 99
	println(h.w)
	k := &get(s).s
	s.s = 'changed'
	println(*k)
	t := [Ee.a, .b]
	assert t == [.a, .b], 'x'
	if t != [.b] && t == [.a, .b] {
		println('ok')
	}
	println(sizeof(Ee) == 4 && sizeof(Ee) < sizeof(u64))
}
