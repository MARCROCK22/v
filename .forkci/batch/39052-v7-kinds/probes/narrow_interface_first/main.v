interface Animal {
	n int
}

struct Dog {
	n int
}

fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	s := Animal(Dog{4})
	if s is Dog {
		v, w := s, true
		r := show(v)
		println(r)
		println(w)
	}
}

fn main() {
	run(1)
	run('s')
}
