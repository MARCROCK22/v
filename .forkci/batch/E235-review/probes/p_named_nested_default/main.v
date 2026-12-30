fn same(value string) string {
	return value
}

struct Inner {
	text string = same('inner')
}

@[params]
struct Options {
	inner Inner
	size int = 3
}

fn show(o Options) string {
	return '${o.inner.text} ${o.size}'
}

struct Handler {
	run fn (Options) string = show
}

fn main() {
	h := Handler{}
	println(h.run(size: 5))
}
