module lib

pub struct Ban {
pub:
	reason string
}

pub fn (b Ban) check() string {
	return 'lib check'
}

pub interface Shower {
	str() string
}

pub fn shown[T](_ T) string {
	$if T is Shower {
		return 'yes'
	} $else {
		return 'no'
	}
}
