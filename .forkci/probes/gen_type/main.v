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
	println(make(1).n)
	println(id(2))
}
