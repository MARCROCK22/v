fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
}

type Named = Item
type Thing = Named | int

struct Outer {
	thing Thing
}

fn main() {
	o := Outer{}
	if o.thing is Named {
		println(o.thing.text)
	}
}
