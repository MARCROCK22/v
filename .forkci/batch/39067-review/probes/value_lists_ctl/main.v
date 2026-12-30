struct Box[T] {
	v T
}

fn (b Box[T]) with(x T) Box[T] {
	return Box[T]{
		v: x
	}
}

fn (b Box[T]) name() string {
	return T.name
}

fn (b Box[T]) get() T {
	return b.v
}

struct Pair[T] {
	a T
	b T
}

fn maybe[T](x T, ok bool) ?T {
	if ok {
		return x
	}
	return none
}

fn same[T](x T) T {
	return x
}

fn make[T](x T, y T) {
	list := [x, y]
	pair := Pair[T]{x, y}
	println(list.len + int(pair.a == x))
	b0 := Box{
		v: [x, y]
	}
	println(b0.with([x, y]).name())
	b1 := Box{
		v: [[x], [y]]
	}
	println(b1.with([[x], [y]]).name())
	b2 := Box{
		v: list[..1]
	}
	println(b2.with(list[..1]).name())
	b3 := Box{
		v: {
			'k': x
		}
	}
	println(b3.with({
			'k': x
		}).name())
}

fn main() {
	make(2, 3)
	make('a', 'b')
}
