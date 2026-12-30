@[params]
struct Options {
	text string = show(4)
}

interface Runner {
	run(o Options) string
}

struct Task {}

fn (t Task) run(o Options) string {
	return o.text
}

fn show[T](value T) string {
	return 'show ${value}'
}

fn main() {
	println(show('x'))
	r := Runner(Task{})
	println(r.run())
}
