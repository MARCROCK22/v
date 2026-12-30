fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
}

type Maybe[T] = T | int

struct Outer {
	thing Maybe[Item]
}

fn main() {
	outer := Outer{}
	println(outer.thing is Item)
}
