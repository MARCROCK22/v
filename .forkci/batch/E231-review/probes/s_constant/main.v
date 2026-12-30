fn same(value string) string {
	return value
}

const word = same('word')

struct Item {
	text string = word
}

type Thing = Item | int

struct Outer {
	thing Thing
}

fn show(thing Thing) string {
	if thing is Item {
		return thing.text
	}
	return 'other'
}

fn main() {
	o := Outer{}
	println(show(o.thing))
}
