struct Host[T] {
	x T
}

fn (h Host[T]) run() {
	x := h.x
	c := chan [][]T{cap: 1}
	c <- [[x], [x]]
	r := <-c
	println(r)
}

fn main() {
	Host[int]{1}.run()
	Host[string]{'s'}.run()
}
