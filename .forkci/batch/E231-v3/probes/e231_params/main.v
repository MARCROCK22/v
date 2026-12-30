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

@[params]
struct Options {
	thing Thing
}

fn run(o Options) string {
	return show(o.thing)
}

fn main() {
	println(run())
}
