fn same(value string) string {
	return value
}

@[params]
struct Options {
	text string = same('options')
}

interface Runner {
	run fn (Options) string
}

struct Handler {
	run fn (Options) string = show
}

fn show(o Options) string {
	return o.text
}

fn main() {
	r := Runner(Handler{})
	println(r.run())
	println(r.run(text: 'a'))
}
