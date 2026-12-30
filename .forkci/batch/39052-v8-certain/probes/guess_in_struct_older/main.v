fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

struct Box[T] {
	item T
}

fn run[T](x T) {
	if x == x {
		v := [x]
		println(v.len)
	}
	f := fn (n int) f64 {
		return f64(n) + 0.5
	}
	w, v := true, Box{
		item: f(2)
	}
	r := show(v.item)
	println(r)
	println(w)
}

fn main() {
	run(1)
	run('s')
}
