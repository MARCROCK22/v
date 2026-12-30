module lib

pub struct Ban {
pub:
	reason string
}

pub fn (b Ban) check() string {
	return 'lib check'
}

pub fn fail[T](e T) string {
	give(e) or { return '${err is T} ${err.msg()}' }
	return 'none'
}

fn give[T](e T) ! {
	return e
}

pub fn plain[T](_ T) string {
	$if T is IError {
		return 'yes'
	} $else {
		return 'no'
	}
}
