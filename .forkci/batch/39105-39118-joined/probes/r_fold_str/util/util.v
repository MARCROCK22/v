module util

pub fn contains(s string) string {
	return 'mod contains ${s}'
}

pub fn to_upper() string {
	return 'mod to_upper'
}

pub fn repeat(n int) string {
	return 'mod repeat ${n}'
}

pub fn split(s string) []string {
	return ['mod split ${s}']
}

pub fn index(s string) ?int {
	return 1234
}

pub fn replace(a string, b string) string {
	return 'mod replace'
}

pub fn starts_with(a string) bool {
	return false
}
