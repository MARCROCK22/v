fn same(value string) string {
	return value
}

@[params]
struct Options {
	text string = same('options')
}

struct Handler[T] {
	run fn (T, Options) string = unsafe { nil }
}

fn show(n int, o Options) string {
	return '${n} ${o.text}'
}

fn main() {
	h := Handler[int]{
		run: show
	}
	println(h.run(4))
	println(h.run(5, text: 'a'))
}
