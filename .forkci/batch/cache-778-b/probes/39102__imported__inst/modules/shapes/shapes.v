@[generated]
module shapes

pub struct generic {
pub:
	n int
}

pub fn make(n int) generic {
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

pub fn run() int {
	return id(make(2)).n + last([make(3), make(4)]).n
}
