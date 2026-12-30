module calc

const isnil = is_positive

fn is_positive(n int) bool {
	return n > 0
}

pub fn get() string {
	return '${isnil(0)} ${isnil(5)}'
}
