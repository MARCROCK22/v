module units

pub type Degree = f64

pub interface Shouter {
	shout() string
}

pub fn call[T](a T) string {
	s := Shouter(a)
	return s.shout()
}
