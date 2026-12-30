struct Box[T] {
	value T
}

fn (b Box[T]) text(s string) string {
	return '${s}${b.value}'
}

fn (b Box[T]) kinds[U]() string {
	return '${T.name},${U.name}'
}

fn run[A](a A) {
	b := Box[A]{a}
	p := &b
	f := p.text
	println(f('v '))
}

fn main() {
	b := Box[int]{5}
	p := &b
	f := p.text
	println(f('v '))
	k := p.kinds[u8]
	println(k())
	run('s')
	run(1.5)
}
