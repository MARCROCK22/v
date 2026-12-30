fn half[T](x T, ok bool) ?T {
	if !ok {
		return none
	}
	return x
}

fn start[T](x T, ok bool) thread ?T {
	return spawn half[T](x, ok)
}

fn main() {
	a := start(3, true)
	println(a.wait() or { -1 })
	b := start('b', false)
	println(b.wait() or { 'none' })
}
