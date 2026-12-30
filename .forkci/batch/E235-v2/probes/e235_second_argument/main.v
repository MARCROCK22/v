@[params]
struct Options {
	text string = 'options'
}

struct Handler {
	run fn (Options) string = show
}

fn show(o Options) string {
	return o.text
}

struct Maker {
	make fn (int, Options) string = join
}

fn join(n int, o Options) string {
	return '${n} ${o.text}'
}

fn main() {
	m := Maker{}
	println(m.make(1))
}
