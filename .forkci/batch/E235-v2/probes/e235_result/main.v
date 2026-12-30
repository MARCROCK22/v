@[params]
struct Options {
	text string = 'options'
	size int    = 3
}

fn show(o Options) string {
	return '${o.text} ${o.size}'
}

struct Handler {
	run fn (Options) !string = read
}

fn read(o Options) !string {
	return o.text
}

fn main() {
	h := Handler{}
	println(h.run()!)
}
