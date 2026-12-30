fn same[T](value T) T {
	return value
}
@[params]
struct Options {
	text string = same('options')
	n    int
}

interface Runner {
	run(o Options) string
}

struct Task {}

fn (t Task) run(o Options) string {
	return '${o.text} ${o.n}'
}
struct Holder {
	runner Runner
}

fn main() {
	h := Holder{Task{}}
	println(h.runner.run())
}
