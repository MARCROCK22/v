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

fn last[T](xs []T) T {
	return xs[xs.len - 1]
}

fn main() {
	println(last([make(6)]).n)
}
