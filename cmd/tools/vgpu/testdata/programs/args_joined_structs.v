struct N {
mut:
	a int
	b int
	c int
	d string
}

struct H {
mut:
	n N
}

fn f(c bool, n N, mut h H) []N {
	mut a := []N{}
	for _ in 0 .. 3 {
		a << if c { n } else { N{ a: 5 } }
		h.n = if c { n } else { N{ a: 6 } }
		x := if c { n } else { N{ a: 7 } }
		a << x
		a << match c {
			true { h.n }
			else { N{ a: 9 } }
		}
	}
	return a
}

fn main() {
	n := N{
		a: 1
		b: 2
		d: 'dd'
	}
	mut h := H{}
	println(f(true, n, mut h))
	println(f(false, n, mut h))
	println(f(true, n, mut h))
	println(n)
	println(h)
}
