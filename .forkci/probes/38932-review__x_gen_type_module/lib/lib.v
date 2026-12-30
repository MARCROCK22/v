@[generated]
module lib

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

pub fn run() int {
	return id(make(2)).n
}
