fn same(value string) string {
	return value
}

@[params]
struct Options {
	text string = same('options')
	size int = 3
}

fn show(o Options) string {
	return '${o.text} ${o.size}'
}

struct Handler {
	run fn (Options) string = show
}

fn main() {
	h := Handler{}
	println(h.run(size: 5))
}
