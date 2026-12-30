fn run[T](x T) {
	c := chan chan []T{cap: 1}
	d := chan []T{cap: 1}
	d <- [x]
	c <- d
	e := <-c
	r := <-e
	println(r)
}

fn main() {
	run(1)
	run('s')
}
