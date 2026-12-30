fn same[T](x T) T {
	return x
}

fn work(x string) []string {
	return [x]
}

fn nothing(x string) ! {
	if x == '' {
		return error('empty')
	}
}

fn main() {
	t := spawn work(same('s'))
	println(t.wait())
	ts := [spawn work('a'), spawn work('b')]
	println(ts.wait())
	u := spawn nothing('')
	u.wait() or { println(err) }
}
