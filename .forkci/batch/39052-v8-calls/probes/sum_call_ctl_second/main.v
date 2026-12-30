type Sum = f64 | string

struct Once[T] {
	value T
mut:
	done bool
}

fn (mut o Once[T]) next() ?T {
	if o.done {
		return none
	}
	o.done = true
	return o.value
}

struct Box {}

fn (b Box) same[U](u U) U {
	return u
}

struct Wrap[T] {
	item T
}

fn maybe[T](x T) ?T {
	return x
}

fn two[T](x T) (bool, T) {
	return true, x
}

fn pick[A, B](a A, b B) B {
	return b
}

fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	s := Sum('abc')
	if s is string {
		w, v := true, id(s)
		r := show(v)
		println(r)
		println(w)
	}
}

fn main() {
	run(1)
	run('s')
}
