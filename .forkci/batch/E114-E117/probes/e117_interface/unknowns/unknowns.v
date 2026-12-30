module unknowns

pub interface Named {
	name() string
}

pub fn show(x Named) string {
	return 'I am ${x.name()}'
}

pub fn show_all(xs []Named) int {
	return xs.len
}
