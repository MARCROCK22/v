module calc

const print = add

fn add(n int) int {
	return n + 1000
}

fn maybe(n int) !int {
	if n < 0 {
		return error('negative')
	}
	return n
}

pub fn get() string {
	a := maybe(-1) or { print(1) }
	b := maybe(2) or { print(1) }
	return '${a} ${b}'
}
