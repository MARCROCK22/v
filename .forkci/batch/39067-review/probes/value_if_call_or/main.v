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
	println(Box{
		v: if list.len > 1 { x } else { y }
	}.with(if list.len > 1 { x } else { y }).name())
	println(Box{
		v: same(x)
	}.with(same(x)).name())
	println(Box{
		v: maybe(x, false) or { y }
	}.with(maybe(x, false) or { y }).name())
}

fn main() {
	make(2, 3)
	make('a', 'b')
}
