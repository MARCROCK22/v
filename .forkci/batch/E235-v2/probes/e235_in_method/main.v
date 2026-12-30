@[params]
struct Options {
	text string = 'options'
	size int    = 3
}

fn show(o Options) string {
	return '${o.text} ${o.size}'
}

struct Handler {
	run fn (Options) string = show
}

fn (h &Handler) start() string {
	return h.run()
}

fn main() {
	println(Handler{}.start())
}
