module b

struct Box {
	call fn (int) int = fn (n int) int {
		return n + 20
	}
}

fn get() int {
	value := Box{}
	return value.call(1)
}

pub fn sum() int {
	return get()
}
