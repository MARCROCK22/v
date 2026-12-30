struct Holder[T] {
	x T
}

fn (h Holder[T]) get() T {
	return h.x
}

fn work() []int {
	return [8]
}

fn start() thread []int {
	return spawn work()
}

fn main() {
	h := Holder[thread []int]{
		x: start()
	}
	println(h.get().wait())
}
