module tools

pub type Number = int | f64

pub struct Tool {}

pub fn (t Tool) many[T Number](list ...T) string {
	$if list is []T {
		return '${T.name} ${list.len}'
	} $else {
		$compile_error('not a list')
	}
	return ''
}

pub fn (t Tool) any[T](list ...T) string {
	$if list is []T {
		return '${T.name} ${list.len}'
	} $else {
		$compile_error('not a list')
	}
	return ''
}
