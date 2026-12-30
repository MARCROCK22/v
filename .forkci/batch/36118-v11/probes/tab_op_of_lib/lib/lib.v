module lib

pub struct Ban {
pub:
	reason string
}

pub fn (a Ban) == (b Ban) bool {
	return a.reason.len == b.reason.len
}

pub struct Zed {
pub:
	reason string
}

pub interface Anything {}

pub fn name(a Anything) string {
	return a.type_name()
}

pub fn text(a Anything) string {
	return '${a}'
}

pub fn same(a Anything, b Anything) bool {
	return a == b
}

pub fn idx(a Anything) int {
	return a.type_idx()
}
