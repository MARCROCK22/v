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

fn last[T](xs []T) T {
	return xs[xs.len - 1]
}

fn main() {
	println(last([make(6)]).n)
	mut items := [make(1), make(2)]
	items << make(3)
	println(last(items).n)
	println(last([[make(4)], [make(5)]]).len)
}
