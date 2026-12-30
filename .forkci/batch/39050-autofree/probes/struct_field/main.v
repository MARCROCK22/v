fn same[T](x T) T {
	return x
}

struct Item {
	s string
}

fn main() {
	a := ['a', 'b']
	println(Item{
		s: same(a)[7] or { 'none' }
	}.s)
}
