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
fn main() {
	list := [Runner(Task{})]
	println(list[0].run())
	for r in list {
		println(r.run())
	}
}
