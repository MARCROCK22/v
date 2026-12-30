module zone

pub fn total() int {
	return 1
}

@[export: 'exported_total']
pub fn exported() int {
	return 1
}
