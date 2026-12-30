fn same(value string) string {
	return value
}

const word = same('word')

@[params]
struct Options {
	text string = word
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
