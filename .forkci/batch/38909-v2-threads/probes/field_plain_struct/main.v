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
	j := Ints{
		t: spawn pair(3)
	}
	println(j.t.wait())
	println(x)
}

fn main() {
	run(1)
	run('s')
}
