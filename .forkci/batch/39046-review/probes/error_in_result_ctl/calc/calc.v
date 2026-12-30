module calc

const failure = describe

fn describe(s string) string {
	return s + '!'
}

fn text(n int) !string {
	if n > 5 {
		return none_text()
	}
	return failure('a')
}

fn none_text() string {
	return 'none'
}

pub fn get() string {
	return text(1) or { 'failed ' + err.msg() }
}
