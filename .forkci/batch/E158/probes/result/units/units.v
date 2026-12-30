module units

pub type Degree = f64

fn try[T](a T, ok bool) !T {
	if ok {
		return a
	}
	return error('no')
}

pub fn get[T](a T, b T) T {
	return try(a, false) or { b }
}
