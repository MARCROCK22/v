fn first(value string) string {
	return second(value) + '1'
}

fn second(value string) string {
	return value + '2'
}

struct Item {
	text string = first('item')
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
