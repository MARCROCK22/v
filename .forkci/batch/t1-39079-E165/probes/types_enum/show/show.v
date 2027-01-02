module show

pub fn text[T](x T) string {
	return '${x}, ' + x.str()
}

pub fn list[T](x T) string {
	return '${[x]}'
}
