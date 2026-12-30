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
	word := 'x'
	h := Handler{
		run: fn [word] (o Options) string {
			return word + o.text
		}
	}
	println(h.run())
}
