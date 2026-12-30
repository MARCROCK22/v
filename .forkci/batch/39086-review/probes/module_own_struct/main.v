import jobs

struct Item {
	n int
}

struct Tag {
	s string
}

fn main() {
	println(jobs.tags(1, 4))
	println(jobs.tags('s', 5))
}
