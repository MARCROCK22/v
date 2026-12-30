import os

@[params]
struct Options {
	text string = os.base('a/item')
}

fn show(o Options) string {
	return o.text
}

struct Handler {
	run fn (Options) string = show
}

fn main() {
	h := Handler{}
	println(h.run())
}
