fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	if x == x {
		v := [x]
		println(v.len)
	}
	n := 2
	w, v := true, match n {
		2 { x }
		else { x }
	}
	r := show(v)
	println(r)
	println(w)
}

fn main() {
	run(1)
	run('s')
}
