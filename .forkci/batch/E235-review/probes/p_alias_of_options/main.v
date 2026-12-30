fn same(value string) string {
	return value
}

@[params]
struct Options {
	text string = same('options')
}

type Settings = Options

struct Handler {
	run fn (Settings) string = show
}

fn show(o Settings) string {
	return o.text
}

fn main() {
	h := Handler{}
	println(h.run())
}
