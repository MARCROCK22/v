import shapes

const holder = shapes.Box{9}

struct Wrapped[T] {
	value T
}

fn (w Wrapped[T]) names[U](u U) string {
	return 'method ${w.value} ${u}'
}

fn run[A](a A) {
	for holder in [Wrapped[A]{a}] {
		println(holder.value)
	}
	r := holder.names[A](a)
	println(r)
}

fn main() {
	run(u8(1))
	run('s')
}
