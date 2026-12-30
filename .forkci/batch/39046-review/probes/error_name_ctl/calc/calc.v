module calc

const failure = describe

fn describe(s string) string {
	return s + '!'
}

pub fn get() string {
	return failure('a')
}
