struct Receiver {
	n int = 7
}

interface Source[T] {
	get() T
}

struct One {
	n int
}

fn (o One) get() int {
	return o.n
}

fn (r Receiver) total[T](list ...Source[T]) string {
	mut text := '${T.name}'
	for x in list {
		text += ' ${x.get()}'
	}
	return text
}

fn main() {
	r := Receiver{}
	sources := [Source[int](One{1}), Source[int](One{2})]
	println(r.total(sources[0], sources[1]))
}
