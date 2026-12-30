@[generated]
module main

struct known {
	n int
}

fn make(n int) known {
	return known{
		n: n
	}
}

fn id[T](x T) T {
	return x
}

fn main() {
	println(id(make(2)).n)
}
