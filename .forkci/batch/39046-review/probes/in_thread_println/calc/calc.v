module calc

const println = add

fn add(n int) int {
	return n + 1000
}

pub fn get() int {
	t := spawn println(1)
	return t.wait()
}
