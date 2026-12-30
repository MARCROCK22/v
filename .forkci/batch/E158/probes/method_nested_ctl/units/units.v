module units

pub type Degree = f64

fn echo[T](a T) T {
	return a
}

fn call2[T](a T) string {
	return a.shout()
}

pub fn call[T](a T) string {
	return echo(a).shout() + call2(a)
}
