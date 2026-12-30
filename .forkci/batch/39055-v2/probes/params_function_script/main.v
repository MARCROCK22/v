fn same[T](value T) T {
	return value
}
@[params]
struct Options {
	text string = same('options')
}

fn run(o Options) string {
	return o.text
}

println(run())
