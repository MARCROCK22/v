module lib

pub struct Empty {}

pub fn (e Empty) str() string {
	return 'nothing'
}

pub fn text[T](value T) string {
	$if T is Empty {
		return 'empty: ' + value.str()
	}
	return 'other'
}
