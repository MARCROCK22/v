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
	j := Job[T]{
		t: spawn pair(x)
	}
	t := j.t
	println(t.wait())
}

fn main() {
	run(1)
	run('s')
}
