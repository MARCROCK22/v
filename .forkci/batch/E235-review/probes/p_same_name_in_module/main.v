import shop

@[params]
struct Options {
	text string = 'main'
}

fn show(o Options) string {
	return o.text
}

struct Handler {
	run fn (Options) string = show
}

fn main() {
	h := shop.Handler{}
	println(h.run())
	println(Handler{}.run())
}
