module calc

const act = add

fn add(n int) int {
	return n + 1000
}

pub fn get() string {
	f := act
	return '${f(1)} ${[1, 2].map(act)} ${[3].map(act(it))}'
}
