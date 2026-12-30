fn same[T](x T) T {
	return x
}

fn need(s string) string {
	return '<${s}>'
}

fn main() {
	a := ['a', 'b']
	println(need(same(a)[7] or { 'none' }))
}
