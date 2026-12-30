fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

struct Once {
mut:
	done bool
}

fn (mut o Once) next() ?f64 {
	if o.done {
		return none
	}
	o.done = true
	return 2.5
}

fn run[T](x T) {
	if x == x {
		a := [x]
		println(a.len)
	}
	for a in Once{} {
		w, v := true, a + 1
		r := show(v)
		println(r)
		println(w)
	}
}

fn main() {
	run(1)
	run('s')
}
