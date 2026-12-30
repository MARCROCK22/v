struct Item {
	text string = mark('item')
}

@[params]
struct Options {
	text string = mark('options')
}

interface Runner {
	run(o Options) string
}

struct Task {}

fn (t Task) run(o Options) string {
	return o.text
}

fn mark(value string) string {
	return 'plain ${value}'
}

fn same[T](x T) T {
	return x
}

fn main() {
	println(same(7))
	items := map[string]Item{}
	println(items['a'].text)
}
