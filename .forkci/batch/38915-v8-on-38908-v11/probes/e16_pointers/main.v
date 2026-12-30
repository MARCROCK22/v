struct Holder[T] {
mut:
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name} ${h.value}'
}

fn (mut h Holder[T]) put[U](v T, _ U) {
	h.value = v
}

struct Outer[T] {
	Holder[T]
}

struct Wrap[T] {
mut:
	o  Outer[T]
	p  &Outer[T] = unsafe { nil }
	os []Outer[T]
}

fn make[T](v T) Outer[T] {
	return Outer[T]{
		value: v
	}
}

fn make_ref[T](v T) &Outer[T] {
	return &Outer[T]{
		value: v
	}
}

fn main() {
	mut w := Wrap[string]{
		o: make('o')
		p: make_ref('p')
		os: [make('0'), make('1')]
	}
	println(w.o.names(1))
	println(w.p.names(1))
	println(w.os[1].names(1))
	println(make('m').names(1))
	println(make_ref('r').names[int](1))
	w.o.put('oo', 1)
	w.p.put[bool]('pp', true)
	w.os[0].put('00', 1)
	println(w.o.names[int](1))
	println(w.p.names[int](1))
	println(w.os[0].names[int](1))
	for x in w.os {
		println(x.names(true))
	}
	for mut x in w.os {
		x.put('z', 1)
	}
	println(w.os.map(it.names(1)))
}
