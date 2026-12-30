module a

struct Box {
	call fn (int) int = fn (n int) int {
		return n + 10
	}
}

fn get() int {
	value := Box{}
	return value.call(1)
}

pub fn sum() int {
	return get()
}
