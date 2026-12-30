fn same(value string) string {
	return value
}

@[params]
struct Options {
	text string = same('options')
}

fn show(o Options) string {
	return o.text
}

struct Handler {
	run fn (Options) string = show
}

fn main() {
	h := Handler{}
	t := spawn h.run()
	println(t.wait())
}
