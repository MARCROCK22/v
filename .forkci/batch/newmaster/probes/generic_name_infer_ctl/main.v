@[generated]
module main

struct thing {
	n int
}

fn make(n int) thing {
	return thing{
		n: n
	}
}

fn id[T](x T) T {
	return x
}

fn main() {
	println(id(make(2)).n)
}
