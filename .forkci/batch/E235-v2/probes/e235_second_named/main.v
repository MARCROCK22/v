@[params]
struct Options {
	text string = 'options'
	size int    = 3
}

fn show(o Options) string {
	return '${o.text} ${o.size}'
}

struct Maker {
	make fn (int, Options) string = join
}

fn join(n int, o Options) string {
	return '${n} ${show(o)}'
}

fn main() {
	m := Maker{}
	println(m.make(1, size: 5))
}
