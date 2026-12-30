module lib

pub struct Ban {
pub:
	reason string
}

pub struct Bound[T] {
pub:
	proto T
}

pub struct Free {
pub:
	n int
}

pub interface Any {}

pub fn own(b Ban) Ban {
	return b
}

pub fn which[S, T](s S, _ T) string {
	return '${s is Bound[fn (T) T]} ${s is Bound[fn (Ban) Ban]}'
}
