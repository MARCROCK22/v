fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

struct P {
	n int
	d f64
	s Sum
}

fn (p P) half() f64 {
	return p.d / 2
}

type Sum = f64 | string

fn run[T](x T) {
	if x == x {
		v := [x]
		println(v.len)
	}
	p := P{1, 2.5, 'a'}
	w, v := true, p.half() + 1
	r := show(v)
	println(r)
	println(w)
}

fn main() {
	run(1)
	run('s')
}
