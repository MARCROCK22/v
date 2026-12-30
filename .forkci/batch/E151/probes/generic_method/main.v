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

struct Bag[T] {
mut:
	list []T
}

fn (mut b Bag[T]) add(x T) {
	b.list << x
}

fn (b Bag[T]) name[U](x U) string {
	return U.name
}

fn run(h Holder) {
	mut b := Bag[int]{}
	if h.o != none {
		b.add(h.o)
		println(b.name(h.o))
	}
	println(b.list)
}

fn main() {
	run(Holder{
		o: 3
		all: [?int(1), none]
	})
}
