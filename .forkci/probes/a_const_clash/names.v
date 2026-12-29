module main

struct Info {
	size int
}

const m = Info{9}

fn other() int {
	return (m).size
}
