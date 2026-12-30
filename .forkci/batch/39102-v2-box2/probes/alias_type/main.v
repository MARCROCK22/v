@[generated]
module main

type generic = int

fn pick(n int) generic {
	return generic(n)
}

fn id[T](x T) T {
	return x
}

fn main() {
	println(int(id(pick(9))) + 1)
	println(id([pick(1), pick(2)]).len)
}
