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

type Named = Thing

struct Outer {
	thing Named
}

fn main() {
	o := Outer{}
	println(show(o.thing))
}
