module lib

pub fn used() int {
	return 1
}

pub fn first[T](x T) string {
	mut m := map[string]fn () string{}
	m['a] b'] = fn () string { return @LOCATION }
	f := m['a] b'] or { return 'none' }
	return f()
}
