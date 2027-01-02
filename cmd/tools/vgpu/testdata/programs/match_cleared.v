type Su = int | string

struct In {
	a string
	b []string
}

struct T {
mut:
	a  int    = 4
	s  string = 'default'
	m  map[string]int
	l  []int
	in In
	p  &int = unsafe { nil }
	u  Su
	f  [4]int
	e  string
	g  [3]string
	h  int
}

fn main() {
	mut t := unsafe { &T(malloc(int(sizeof(T)))) }
	unsafe { vmemset(t, 0, int(sizeof(T))) }
	println(t.a)
	println(t.s.len)
	println(t.s == '')
	println('${t.s}x')
	x := t.s
	println(x + 'a')
	println(t.l.len)
	println(t.in.a.len + t.in.b.len)
	println(t.g[2].len + t.g[0].len)
	println(t.h)
	println(t.p == unsafe { nil })
	println(t.f)
	t.e += 'e'
	println(t.e)
	t.l = [3]
	t.m = {
		'b': 2
	}
	println(t.m)
	unsafe {
		vmemset(t, 0, int(sizeof(T)))
	}
	println(t.l.len)
	println('${t.e}.')
}
