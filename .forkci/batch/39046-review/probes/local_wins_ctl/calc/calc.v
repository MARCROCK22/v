module calc

const act = add

fn add(n int) int {
	return n + 1000
}

fn twice(n int) int {
	return n * 2
}

fn call(act fn (int) int) int {
	return act(4)
}

pub fn get() string {
	return '${call(twice)} ${act(1)}'
}
