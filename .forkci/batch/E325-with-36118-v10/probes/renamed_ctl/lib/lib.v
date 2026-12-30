module lib

pub struct Empty {}

pub fn kind[T](value T) string {
	return $if T is Empty {
		'empty'
	} $else {
		'other'
	}
}
