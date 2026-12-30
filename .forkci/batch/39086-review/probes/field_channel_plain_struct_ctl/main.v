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
	q := IntQueue{
		c: chan []int{cap: 1}
	}
	q.c <- [3]
	println(<-q.c)
	println(x)
}

fn main() {
	run(1)
	run('s')
}
