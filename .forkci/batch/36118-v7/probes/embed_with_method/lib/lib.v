module lib

pub struct Ban {
pub:
	reason string
}

pub fn (b Ban) check() string {
	return 'lib check'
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
