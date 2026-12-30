import knowns

fn id[T](x T) T {
	return x
}

fn main() {
	println(id(knowns.Item{1}).n)
	println(knowns.wrap(knowns.Item{2}).v.n)
	println(knowns.wrap(3).v)
	first := knowns.first([knowns.Item{4}]) or { return }
	println(first.n)
	println(knowns.Box[knowns.Item]{knowns.Item{5}}.v.n)
}
