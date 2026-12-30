import shapes

struct Wrapped[T] {
	value T
}

fn (w Wrapped[T]) names[U](u U) string {
	return 'method ${w.value} ${u}'
}

fn run[A](a A) {
	ch := chan Wrapped[A]{cap: 1}
	ch <- Wrapped[A]{a}
	select {
		shapes := <-ch {
			println(shapes.value)
		}
	}
	f := shapes.names[A]
	r := f(a)
	println(r)
}

fn main() {
	run(u8(1))
	run('s')
}
