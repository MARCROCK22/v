module calc

const inc = pair

fn pair(n int) (int, string) {
	return n + 1000, 'p'
}

pub fn get() string {
	a, b := inc(1)
	return '${a}${b}'
}
