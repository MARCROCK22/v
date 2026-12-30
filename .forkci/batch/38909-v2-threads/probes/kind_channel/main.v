fn run[T](x T) {
	f := fn [T](x T) chan []T {
		c := chan []T{cap: 1}
		c <- [x, x]
		return c
	}
	t := spawn f(x)
	c := t.wait()
	r := <-c
	println(r)
}

fn main() {
	run(1)
	run('s')
}
