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
	n := 1
	println(pn(if same(n) > 0 { r } else { r }))
	mut z := r
	z = if same(n) > 0 { r } else { r }
	println(z.s)
	return if same(n) > 0 { r } else { r }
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
