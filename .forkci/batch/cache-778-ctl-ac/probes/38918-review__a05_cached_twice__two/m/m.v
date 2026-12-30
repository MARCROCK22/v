module m

pub fn generic() string {
	return 'm'
}

pub fn through[T](x T) string {
	return '${x}${generic()}'
}
