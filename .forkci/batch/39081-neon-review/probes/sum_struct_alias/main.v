struct Pt {
	x int
	y int
}

type PtAlias = Pt

fn (p PtAlias) str() string {
	return 'Pt(${p.x},${p.y})'
}

type ValAlias = int | string

fn (v ValAlias) str() string {
	return match v {
		int { 'I(${v})' }
		string { 'S(${v})' }
	}
}

struct Holder[T] {
	value T
}

fn (h Holder[T]) get() T {
	return h.value
}

fn same[T](x T) T {
	return x
}

fn main() {
	println(same(PtAlias{1, 2}))
	println(Holder[PtAlias]{PtAlias{3, 4}}.get())
	println(same(ValAlias(5)))
	println(same(ValAlias('hi')))
}
