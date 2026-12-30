struct Box[T] {
	v T
}

struct Host[T] {
	x T
}

fn (h Host[T]) run() {
	x := h.x
	c := chan []Box[T]{cap: 1}
	c <- [Box[T]{x}]
	r := <-c
	println(r[0].v)
}

fn main() {
	Host[int]{1}.run()
	Host[string]{'s'}.run()
}
