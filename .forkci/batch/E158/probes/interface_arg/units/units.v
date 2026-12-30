module units

pub type Degree = f64

pub interface Shouter {
	shout() string
}

fn use(s Shouter) string {
	return s.shout()
}

pub fn call[T](a T) string {
	return use(a)
}
