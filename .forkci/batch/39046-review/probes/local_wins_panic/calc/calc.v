module calc

const panic = add

fn add(n int) int {
	return n + 1000
}

fn twice(n int) int {
	return n * 2
}

fn call(panic fn (int) int) int {
	return panic(4)
}

pub fn get() string {
	return '${call(twice)} ${panic(1)}'
}
