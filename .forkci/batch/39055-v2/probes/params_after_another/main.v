fn same[T](value T) T {
	return value
}
@[params]
struct Options {
	text string = same('options')
	n    int
}

interface Runner {
	run(name string, o Options) string
}

struct Task {}

fn (t Task) run(name string, o Options) string {
	return '${name} ${o.text} ${o.n}'
}
fn main() {
	r := Runner(Task{})
	println(r.run('a'))
}
