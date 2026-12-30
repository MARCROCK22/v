fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
}

type Maybe[T] = Item | T

struct Outer {
	thing Maybe[int]
}

fn main() {
	outer := Outer{}
	println(outer.thing is Item)
}
