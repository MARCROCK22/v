@[generated]
module main

struct generic {
	n int
}

fn make(n int) generic {
	return generic{
		n: n
	}
}

fn id[T](x T) T {
	return x
}

fn main() {
	println(id(1))
	println(make(3))
	println([make(4)])
}
