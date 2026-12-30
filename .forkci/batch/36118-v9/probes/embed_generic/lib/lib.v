module lib

pub struct Ban {
pub:
	reason string
}

pub fn (b Ban) check() string {
	return 'lib check'
}

pub struct Crate[T] {
pub:
	content T
}

pub fn (c Crate[T]) check() string {
	return 'lib crate'
}

pub interface Guard {
	check() string
}

pub fn guarded[T](_ T) string {
	$if T is Guard {
		return 'yes'
	} $else {
		return 'no'
	}
}
