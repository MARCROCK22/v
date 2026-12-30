fn same[T](x T) T {
	return x
}

fn need(s string) string {
	return s
}

struct Rec {
	s string
}

struct Hold {
	p &Rec
}

fn (h Hold) get() &Rec {
	return h.p
}

fn maybe[T](x T) ?T {
	return x
}

fn pn(p &Rec) string {
	return p.s
}

fn show[T](x T) &Rec {
	r := &Rec{
		s: 'q'
	}
	a := [r]
	println(pn((maybe(a) or { [r] })[0]))
	mut z := r
	z = (maybe(a) or { [r] })[0]
	println(z.s)
	return (maybe(a) or { [r] })[0]
}

fn main() {
	r := &Rec{
		s: 'w'
	}
	println(same(r).s)
	println(same(*r).s)
	println((maybe(r) or { r }).s)
	println(show(1.5).s)
}
