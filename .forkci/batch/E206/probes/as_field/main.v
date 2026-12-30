struct Job[T] {
	c chan []T
}

fn run[T](x T) {
	j := Job[T]{
		c: chan []T{cap: 1}
	}
	j.c <- [x, x]
	r := <-j.c
	println(r)
}

fn main() {
	run(1)
	run('s')
}
