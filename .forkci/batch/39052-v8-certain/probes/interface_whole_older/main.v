fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

interface Named {
	name string
}

struct User {
	name string
}

fn run[T](x T) {
	if x == x {
		v := [x]
		println(v.len)
	}
	s := Named(User{'u'})
	w, v := true, s
	r := id(v)
	println(r.name)
	println(w)
}

fn main() {
	run(1)
	run('s')
}
