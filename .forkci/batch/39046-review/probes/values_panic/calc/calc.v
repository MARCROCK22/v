module calc

const panic = add

fn add(n int) int {
	return n + 1000
}

pub fn get() string {
	f := panic
	return '${f(1)} ${[1, 2].map(panic)} ${[3].map(panic(it))}'
}
