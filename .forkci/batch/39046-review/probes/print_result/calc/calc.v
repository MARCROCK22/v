module calc

const println = shout

fn shout(s string) string {
	return s.to_upper()
}

pub fn get() string {
	return println('a')
}
