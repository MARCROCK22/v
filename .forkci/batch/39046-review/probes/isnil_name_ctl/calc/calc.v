module calc

const positive = is_positive

fn is_positive(n int) bool {
	return n > 0
}

pub fn get() string {
	return '${positive(0)} ${positive(5)}'
}
