fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
}

type Maybe[T] = T | Item

struct Outer {
	thing Maybe[int]
}

fn main() {
	outer := Outer{}
	println(outer.thing is int)
}
