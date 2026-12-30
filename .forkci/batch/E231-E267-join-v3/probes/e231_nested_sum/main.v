fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

type Thing = Item | int

fn show(thing Thing) string {
	if thing is Item {
		return thing.text
	}
	return 'other'
}

type Nested = Thing | string

struct Outer {
	nested Nested
}

fn main() {
	o := Outer{}
	if o.nested is Thing {
		println(show(o.nested))
	}
}
