struct Job[T] {
	t thread []T
}

struct Ints {
	t thread []int
}

struct Queue[T] {
	c chan []T
}

struct IntQueue {
	c chan []int
}

fn pair[T](x T) []T {
	return [x, x]
}

fn run[T](x T) {
	q := Queue[T]{
		c: chan []T{cap: 1}
	}
	q.c <- [x, x]
	r := <-q.c
	println(r)
}

fn main() {
	run(1)
	run('s')
}
