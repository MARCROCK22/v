module calc

const act = add

fn add(n int) int {
	return n + 1000
}

pub fn get() int {
	t := spawn act(1)
	return t.wait()
}
