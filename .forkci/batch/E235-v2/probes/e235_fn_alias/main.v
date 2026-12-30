@[params]
struct Options {
	text string = 'options'
	size int    = 3
}

fn show(o Options) string {
	return '${o.text} ${o.size}'
}

type Run = fn (Options) string

struct Handler {
	run Run = show
}

fn main() {
	h := Handler{}
	println(h.run())
}
