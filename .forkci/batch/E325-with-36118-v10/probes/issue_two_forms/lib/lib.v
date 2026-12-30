module lib

pub struct Empty {}

pub fn kind[T](value T) string {
	return $if T is Empty {
		'empty'
	} $else {
		'other'
	}
}

pub fn both[T](value T) string {
	$if T !is Empty {
		return 'other'
	}
	return 'empty'
}
