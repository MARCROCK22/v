module calc

const println = add

fn add(n int) int {
	return n + 1000
}

pub fn get() string {
	f := println
	return '${f(1)} ${[1, 2].map(println)} ${[3].map(println(it))}'
}
