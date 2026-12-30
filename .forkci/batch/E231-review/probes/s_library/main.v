import os

struct Item {
	text string = os.base('a/item')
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
