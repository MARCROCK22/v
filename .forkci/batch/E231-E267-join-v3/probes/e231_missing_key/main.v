fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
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
	all := map[string]Outer{}
	println(show(all['a'].thing))
}
