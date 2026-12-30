fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	n := i64(5)
	w, v := true, match x == x {
		true { 0 }
		false { n }
	}
	r := show(v)
	println(r)
	println(w)
}

fn main() {
	run(1)
	run('s')
}
