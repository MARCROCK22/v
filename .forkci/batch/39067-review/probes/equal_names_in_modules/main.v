module main

import boxes

struct Box[T] {
	other T
}

fn (b Box[T]) name() string {
	return 'main ${T.name}'
}

fn make[T](x T) string {
	return boxes.Box{
		v: x
	}.name() + ', ' + Box{
		other: [x]
	}.name()
}

fn main() {
	println(make(2))
	println(make('a'))
}
