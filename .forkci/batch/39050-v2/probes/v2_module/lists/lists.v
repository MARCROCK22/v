module lists

pub fn wrap[T](x T) []T {
	return [x, x]
}
