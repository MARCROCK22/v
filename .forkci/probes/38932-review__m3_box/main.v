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

struct Box[T] {
	v T
}

fn main() {
	println(id(1))
	println(Box[generic]{make(5)}.v.n)
}
