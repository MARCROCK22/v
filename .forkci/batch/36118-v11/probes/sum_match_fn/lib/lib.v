module lib

pub struct Ban {
pub:
	reason string
}

pub fn (b Ban) check() string {
	return 'lib check'
}

pub struct Bound[T] {
pub:
	proto T
}

pub struct Free {
pub:
	n int
}

pub fn match_it[S, T](s S, _ T) string {
	return match s {
		Bound[fn (T) T] { 'bound' }
		else { 'other' }
	}
}
