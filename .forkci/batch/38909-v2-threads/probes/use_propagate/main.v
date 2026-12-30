fn run[T](x T, ok bool) ! {
	f := fn [T](x T, ok bool) ![]T {
		return if ok { [x, x] } else { error('no') }
	}
	t := spawn f(x, ok)
	r := t.wait()!
	println(r)
}

fn main() {
	run(1, true) or { println(err) }
	run('s', true) or { println(err) }
	run('s', false) or { println(err) }
}
