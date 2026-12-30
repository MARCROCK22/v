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

fn pick(n int) generic {
	return match n {
		1 { id(make(10)) }
		2 { last([make(20)]) }
		else { make(0) }
	}
}

fn main() {
	println(pick(1).n)
	println(pick(2).n)
	println(pick(3).n)
	x := if pick(1).n > 5 { id(make(5)) } else { id(make(6)) }
	println(x.n)
	y := match x.n {
		5 { id(make(7)) }
		else { id(make(8)) }
	}
	println(y.n)
	println((if x.n == 5 { last([make(1), make(9)]) } else { id(make(3)) }).n)
}
