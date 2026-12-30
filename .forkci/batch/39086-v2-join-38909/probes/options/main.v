fn run[T](x T) {
	f := fn [T](x T, ok bool) ?[]T {
		return if ok { [x, x] } else { none }
	}
	t := spawn f(x, true)
	r := t.wait() or { [x] }
	println(r)
	u := spawn f(x, false)
	s := u.wait() or { [x] }
	println(s)
	g := fn [T](x T, ok bool) ![]T {
		return if ok { [x, x] } else { error('no') }
	}
	v := spawn g(x, false)
	w := v.wait() or { [x] }
	println(w)
}

fn main() {
	run(1)
	run('s')
}
