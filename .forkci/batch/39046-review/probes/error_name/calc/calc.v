module calc

const error = describe

fn describe(s string) string {
	return s + '!'
}

pub fn get() string {
	return error('a')
}
