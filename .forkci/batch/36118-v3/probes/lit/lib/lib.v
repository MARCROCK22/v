module lib

pub struct Ban {
pub:
	reason string
}

pub interface Invoker {
	invoke() string
}

pub struct Bound[T] {
pub:
	proto T
}

pub fn (b Bound[T]) invoke() string {
	return 'invoked'
}

pub fn wrap[T](proto T) Invoker {
	return Bound[T]{
		proto: proto
	}
}

pub fn lit(i Invoker) bool {
	return i is Bound[Ban]
}

pub fn litg[T](i Invoker, x T) bool {
	return i is Bound[Ban]
}

pub fn litm(i Invoker) bool {
	return match i {
		Bound[Ban] { true }
		else { false }
	}
}

pub fn litmg[T](i Invoker, x T) bool {
	return match i {
		Bound[Ban] { true }
		else { false }
	}
}

pub fn mg[T](i Invoker, x T) bool {
	return match i {
		Bound[T] { true }
		else { false }
	}
}
