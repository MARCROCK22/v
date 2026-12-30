fn first(value string) string {
	return second(value) + '1'
}

fn second(value string) string {
	return value + '2'
}

@[params]
struct Options {
	text string = first('x')
}

fn show(o Options) string {
	return o.text
}

struct Handler {
	run fn (Options) string = show
}

fn main() {
	h := Handler{}
	println(h.run())
}
