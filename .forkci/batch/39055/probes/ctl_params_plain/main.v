fn text() string {
	return 'plain'
}

@[params]
struct Options {
	text string = text()
	n    int
}

interface Runner {
	run(o Options) string
}

struct Task {}

fn (t Task) run(o Options) string {
	return '${o.text} ${o.n}'
}
fn main() {
	r := Runner(Task{})
	println(r.run())
}
