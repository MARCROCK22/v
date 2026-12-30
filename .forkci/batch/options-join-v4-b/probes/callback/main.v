fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn same[T](a T, b T) string {
	return T.name
}

fn count[T](x T, list []T) string {
	return '${T.name} ${list.len}'
}

fn id[T](x T) T {
	return x
}

struct Holder {
mut:
	o ?int
	all []?int
}

fn text_of[T](x T, f fn (T) string) string {
	return '${T.name} ${f(x)}'
}

fn run(h Holder) {
	if h.o != none {
		println(text_of(h.o, fn (n int) string {
			return 'n${n}'
		}))
	}
}

fn main() {
	run(Holder{
		o: 3
		all: [?int(1), none]
	})
}
