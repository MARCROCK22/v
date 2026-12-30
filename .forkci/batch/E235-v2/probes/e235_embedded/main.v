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
	Handler
}

fn main() {
	o := Outer{}
	println(o.run())
}
