import helper as h

struct Item {
	text string = h.mark('item')
}

@[params]
struct Options {
	text string = h.mark('options')
}

interface Runner {
	run(o Options) string
}

struct Task {}

fn (t Task) run(o Options) string {
	return o.text
}

items := map[string]Item{}
println(items['a'].text)
