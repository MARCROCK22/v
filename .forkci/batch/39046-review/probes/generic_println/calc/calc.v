module calc

const println = add

fn add(n int) int {
	return n + 1000
}

pub fn apply[T](value T) string {
	return '${value} ${println(1)}'
}
