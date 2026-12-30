fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
}

@[params]
struct Options {
	item Item = Item{}
	size int  = 3
}

struct Handler {
	run fn (Options) string = show
}

fn show(o Options) string {
	return '${o.item.text} ${o.size}'
}

fn main() {
	h := Handler{}
	println(h.run())
	println(h.run(size: 5))
}
