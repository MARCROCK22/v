fn send[T](c chan []T, x T) {
	c <- [x, x]
}

fn run[T](x T) {
	c := chan []T{}
	t := spawn send(c, x)
	r := <-c
	t.wait()
	println(r)
}

fn main() {
	run(1)
	run('s')
}
