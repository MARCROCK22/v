fn kind[T](x T) string {
	return T.name
}

fn show[T](x T) string {
	return '${T.name}: ${x}'
}

fn same[T](a T, b T) string {
	return T.name
}

fn count[T](x T, list []T) string {
	return '${T.name} ${list.len}'
}

fn turned[T](list []T, x T) string {
	return '${T.name} ${list.len}'
}

struct Holder {
mut:
	o   ?int
	all []?int
}

struct Other {
	o string
}

fn run(h Holder) {
	if h.o != none {
		f := fn (h Other) string {
			return show(h.o)
		}
		println(f(Other{'a'}))
		println(show(h.o))
	}
}

fn main() {
	run(Holder{
		o: 3
	})
}
