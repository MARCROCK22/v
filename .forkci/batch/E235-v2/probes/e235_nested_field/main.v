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

struct Outer {
	handler Handler
}

fn main() {
	o := Outer{}
	println(o.handler.run())
}
