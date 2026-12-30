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

struct Middle {
	thing Thing
}

type Other = Middle | int

struct Outer {
	other Other
}

fn main() {
	o := Outer{}
	if o.other is Middle {
		println(show(o.other.thing))
	}
}
