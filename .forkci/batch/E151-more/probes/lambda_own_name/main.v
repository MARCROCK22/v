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

fn run(h Holder, list []Other) {
	if h.o != none {
		println(list.map(|h| show(h.o)))
		println(show(h.o))
	}
}

fn main() {
	run(Holder{
		o: 3
	}, [Other{'a'}, Other{'b'}])
}
