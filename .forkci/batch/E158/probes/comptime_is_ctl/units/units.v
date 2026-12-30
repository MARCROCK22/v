module units

pub type Degree = f64

pub fn kind[T](a T) string {
	$if T is string {
		return 'string'
	} $else $if T is $alias {
		return 'alias'
	} $else {
		return 'other'
	}
}
