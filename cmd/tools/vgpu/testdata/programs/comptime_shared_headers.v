fn i1_t(s string) string {
	println('t')
	return s
}

struct Ix1Sx {
	n string
	a []string
}

fn i1_ctx(s string, x bool) bool { return (x && s in ['a', 'bb', '']) || s !in ['a', 'zz'] }

fn i1_main() {
	for s in ['', 'a', 'bb', 'b', 'abcd', 'abcde', 'zz', 'é', "q'q", 'a b'] {
		println(s in ['a', 'bb', 'abcd'])
		println(s !in ['a', 'bb', ''])
		println(s in ['abcde', 'é', "q'q"])
		println(i1_ctx(s, true))
		println(!(s in ['a b', 'c']))
		if s in ['a', 'bb'] && s.len == 2 { println('two') }
	}
	x := Ix1Sx{ n: 'f' }
	if x.n in ['f', 'g'] { println('f') }
	if i1_t('k') in ['j', 'k', 'l'] { println('k') }
	y := if x.n !in ['f', 'g'] { 1 } else { 2 }
	println(y)
	n := [1, 2, 3].map(if 'a${it}' in ['a1', 'a3'] { 1 } else { 0 })
	println(n)
	println('x' + ('a' in ['a', 'b']).str())
	println(('a' in ['b', 'x']) == ('c' in ['d', 'x']))
	println('a\n' in ['a', 'a\n'])
	println('a1' in ['a${1}', 'x'])
	println('a'[..0] in ['', 'x'])
	z := 'a'
	println(z in [z, 'b'])
	println(z in []string{})
	for z2 in ['a', 'b'] {
		assert z2 in ['a', 'b']
	}
	match true {
		z in ['a', 'y'] { println('m') }
		else {}
	}
}

struct Ex1Hx {
mut:
	a []int
	b [][]string
	m map[string][]int
}

fn e1_emp() []int { return [] }

fn e1_emp2() []string { return []string{} }

fn e1_add(mut a []int) {
	a << 1
	a << 2
}

fn e1_cap(a []int) int { return a.cap + a.len }

fn e1_main() {
	mut a := e1_emp()
	mut b := e1_emp()
	a << 1
	println(a)
	println(b)
	b << 5
	b << 6
	println(b)
	println(e1_emp())
	mut c := []int{}
	e1_add(mut c)
	println(c)
	mut d := c
	d = []
	println(d)
	println(c)
	d << 9
	println(d)
	println(e1_emp().len)
	mut h := Ex1Hx{}
	h.a << 1
	h.b << ['x']
	h.b << []

	h.b[1] << 'q'
	println(h)
	mut g := Ex1Hx{}
	println(g)
	h.m['k'] << 4
	g = h
	h.a = []
	h.a << 7
	println(g)
	println(h.a)
	println(e1_cap([]))
	mut e := []int{}
	e.insert(0, 3)
	e.prepend(2)
	println(e)
	mut f := e1_emp2()
	f << 'a'
	f.clear()
	f << 'b'
	f.delete(0)
	println(f)
	println(f == e1_emp2())
	println([]int{} == c)
	println(e1_emp2().join(','))
	mut s := []int{}
	s.sort()
	s = s.reverse()
	println(s.filter(it > 1))
	println(s.map(it * 2))
	println(s.clone())
	for x in e1_emp() { println(x) }
	s.trim(0)
}

fn main() {
	i1_main()
	e1_main()
}
