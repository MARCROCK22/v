fn id[U](x U) U {
	return x
}

struct Item {
	name string
	n    int
}

fn run[T](xs []T) {
	w, v := xs, xs.len
	b, a := v, w
	println(xs.map(|v| v.name))
	println(xs.sorted(a.n > b.n).map(it.name))
	println(w.filter(|v| v.n > 1).map(|w| id(w.n)))
	r1 := id(v)
	println(r1)
	p := id(a)
	q := id(b)
	println(p.len + q)
}

fn main() {
	run([Item{'p', 1}, Item{'q', 2}])
}
