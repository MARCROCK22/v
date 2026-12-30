@[params]
struct Options {
	text string = 'options'
	size int    = 3
}

fn show(o Options) string {
	return '${o.text} ${o.size}'
}

struct Tool {}

fn (t Tool) run(o Options) string {
	return show(o)
}

fn main() {
	println(Tool{}.run())
}
