import unknowns

fn id[T](x T) T {
	return x
}

fn main() {
	println(id(unknowns.Item{1}).n)
	println(unknowns.wrap(unknowns.Item{2}).v.n)
	println(unknowns.wrap(3).v)
	first := unknowns.first([unknowns.Item{4}]) or { return }
	println(first.n)
	println(unknowns.Box[unknowns.Item]{unknowns.Item{5}}.v.n)
}
