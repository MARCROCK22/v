module lib

pub struct Empty {}

pub fn name[T]() string {
	$if T is Empty {
		return 'empty'
	}
	return 'other'
}
