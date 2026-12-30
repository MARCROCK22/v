fn noisy() string {
	println('ran')
	return 'default'
}

@[params]
struct Options {
	text string = noisy()
	size int = 3
}

fn show(o Options) string {
	return '${o.text} ${o.size}'
}

struct Handler {
	run fn (Options) string = show
}

fn main() {
	h := Handler{}
	println(h.run())
	println(h.run(text: 'a'))
	println(h.run(size: 5))
}
