module units

pub type Degree = f64

fn echo[T](a T) T {
	return a
}

pub fn same[T](a T, b T) bool {
	return echo(a) == echo(b)
}
