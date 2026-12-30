import jobs

struct Item {
	n int
}

struct Tag {
	s string
}

fn main() {
	println(jobs.both(1))
	println(jobs.both('s'))
	println(jobs.both(Item{3})[1].n)
}
