struct In {
mut:
	n ?int
}

struct Out {
mut:
	in In
	l  []In
}

fn main() {
	mut o := Out{
		in: In{
			n: 1
		}
		l:  [In{
			n: 2
		}]
	}
	if o.in.n != none {
		o.in.n += 4
	}
	if o.l[0].n != none {
		o.l[0].n *= 4
	}
	println(o.in.n or { -1 })
	println(o.l[0].n or { -1 })
	f := fn [mut o] () int {
		if o.in.n != none {
			o.in.n += 4
		}
		return o.in.n or { -1 }
	}
	println(f())
	println(f())
}
