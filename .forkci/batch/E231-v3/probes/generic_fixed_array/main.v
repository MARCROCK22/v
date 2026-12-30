fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
}

type Maybe[T] = Item | T

struct Outer {
	things [2]Maybe[int]
}

fn main() {
	outer := Outer{}
	println(outer.things[1] is Item)
}
