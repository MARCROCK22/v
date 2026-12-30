fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	f := fn (n int) i64 {
		return i64(n)
	}
	w, v := true, match x == x {
		true { f(3) }
		false { 0 }
	}
	r := show(v)
	println(r)
	println(w)
}

fn main() {
	run(1)
	run('s')
}
