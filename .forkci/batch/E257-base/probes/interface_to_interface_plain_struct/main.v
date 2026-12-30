interface Sized {
mut:
	size int
}

interface Named {
	name() string
}

struct Plain {
mut:
	size int
}

fn (p Plain) name() string {
	return 'plain'
}

fn read(item Named) int {
	if item is Sized {
		return item.size
	}
	return -1
}

fn main() {
	println(read(Plain{ size: 2 }))
}
