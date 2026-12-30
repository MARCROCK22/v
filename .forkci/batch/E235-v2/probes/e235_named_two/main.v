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

fn main() {
	h := Handler{}
	println(h.run(size: 4, text: 'a'))
}
