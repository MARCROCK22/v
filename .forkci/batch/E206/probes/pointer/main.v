struct Box[T] {
	v T
}

fn run[T](x T) {
	c := chan &Box[T]{cap: 1}
	c <- &Box[T]{x}
	r := <-c
	println(r.v)
}

fn main() {
	run(1)
	run('s')
}
