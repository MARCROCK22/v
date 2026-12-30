fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
}

type Thing = Item | int

@[params]
struct Options {
	thing Thing
}

fn show(o Options) string {
	return if o.thing is Item { o.thing.text } else { 'int' }
}

struct Handler {
	run fn (Options) string = show
}

fn main() {
	h := Handler{}
	println(h.run())
}
