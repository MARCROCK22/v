module main

import boxes

struct Box[T] {
	other T
}

fn (b Box[T]) name() string {
	return 'main ${T.name}'
}

fn make[T](x T) string {
	a := boxes.Box{
		v: x
	}
	b := Box{
		other: [x]
	}
	return a.name() + ', ' + b.name()
}

fn main() {
	println(make(2))
	println(make('a'))
}
