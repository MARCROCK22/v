@[params]
struct Options {
	text string = 'options'
	size int    = 3
}

fn show(o Options) string {
	return '${o.text} ${o.size}'
}

struct Counter {
mut:
	n int
}

fn add(mut c Counter, o Options) {
	c.n += o.size
}

struct Handler {
	run fn (mut Counter, Options) = add
}

fn main() {
	h := Handler{}
	mut c := Counter{}
	h.run(mut c)
	h.run(mut c, size: 4)
	println(c.n)
}
