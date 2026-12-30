fn same(value string) string {
	return value
}

struct Inner {
	text string = same('inner')
}

@[params]
struct Options {
	inner Inner
}

fn show(o Options) string {
	return o.inner.text
}

struct Handler {
	run fn (Options) string = show
}

fn main() {
	println(same('used'))
	h := Handler{}
	println(h.run())
}
