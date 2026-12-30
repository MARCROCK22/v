fn run[T](x T) {
	c := chan map[string][]T{cap: 1}
	c <- {
		'k': [x]
	}
	r := <-c
	println(r)
}

fn main() {
	run(1)
	run('s')
}
