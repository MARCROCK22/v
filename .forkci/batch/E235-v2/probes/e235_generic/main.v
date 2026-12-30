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

fn call[T](h T) string {
	return h.run()
}

fn main() {
	println(call(Handler{}))
}
