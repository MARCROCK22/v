module lib

pub struct Error {
pub:
	text string
}

pub fn Error.new(s string) Error {
	return Error{s}
}

pub fn f() string {
	return Error.new('lib').text
}
