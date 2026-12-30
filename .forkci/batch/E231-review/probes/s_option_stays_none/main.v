fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
}

type Thing = Item | int

struct Outer {
	thing ?Thing
}

fn main() {
	o := Outer{}
	println(o.thing == none)
}
