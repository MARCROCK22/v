fn same(value string) string {
	return value
}

struct Box[T] {
	value T
	text  string = same('box')
}

type Maybe[T] = Box[T] | string

struct Outer {
	thing Maybe[int]
}

fn main() {
	outer := Outer{}
	println(outer.thing is Box[int])
}
