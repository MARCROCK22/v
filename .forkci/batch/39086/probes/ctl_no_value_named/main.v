fn check[T](x T, bad bool) ! {
	if bad {
		return error('bad ${x}')
	}
}

fn run[T](x T, bad bool) {
	t := spawn check(x, bad)
	t.wait() or { println(err) }
	mut ts := []thread !{}
	ts << spawn check(x, false)
	ts.wait() or { println(err) }
}

fn main() {
	run(1, true)
	run('s', true)
}
