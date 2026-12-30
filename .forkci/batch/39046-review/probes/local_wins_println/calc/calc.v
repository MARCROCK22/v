module calc

const println = add

fn add(n int) int {
	return n + 1000
}

fn twice(n int) int {
	return n * 2
}

fn call(println fn (int) int) int {
	return println(4)
}

pub fn get() string {
	return '${call(twice)} ${println(1)}'
}
