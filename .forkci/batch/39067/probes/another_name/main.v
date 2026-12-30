struct Box[E] {
	v E
}

fn (b Box[E]) with(x E) Box[E] {
	return Box[E]{
		v: x
	}
}

fn (b Box[E]) name() string {
	return E.name
}

fn (b Box[E]) get() E {
	return b.v
}

fn (b Box[E]) kind[U](u U) string {
	return '${E.name},${U.name},${u}'
}

fn make[T](x T) string {
	return Box{
		v: x
	}.name()
}

fn main() {
	println(make(2))
	println(make('a'))
}
