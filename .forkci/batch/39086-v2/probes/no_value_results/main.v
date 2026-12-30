fn run[T](x T, bad bool) {
	f := fn [T](x T, bad bool) ! {
		if bad {
			return error('bad ${x}')
		}
	}
	t := spawn f(x, bad)
	t.wait() or { println(err) }
	g := fn [T](x T, bad bool) ? {
		if bad {
			return none
		}
		println(x)
	}
	u := spawn g(x, bad)
	u.wait() or { println('none') }
}

fn main() {
	run(1, true)
	run('s', true)
	run(2, false)
}
