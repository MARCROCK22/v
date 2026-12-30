@[generated]
module main

struct unknown {
	n int
}

fn make(n int) unknown {
	return unknown{
		n: n
	}
}

fn id[T](x T) T {
	return x
}

fn main() {
	println(id(make(2)).n)
}
