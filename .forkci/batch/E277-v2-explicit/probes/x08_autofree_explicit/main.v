import builtin.closure

fn text(s string) string {
	return s.repeat(2)
}

fn grow(mut xs []string, s string) int {
	xs << text(s)
	return xs.len
}

fn use(a int, b int) {
	assert a > 0 && b > 0
}

fn main() {
	mut lifetime := closure.new_lifetime()
	mut xs := [text('a'), text('b')]
	lifetime.frame(fn [mut xs] () {
		use(grow(mut xs, 'x'), xs.len)
	})!
	lifetime.reclaim_all()!
	other := [text('c'), text('d'), text('e')]
	println(xs)
	println(other)
}
