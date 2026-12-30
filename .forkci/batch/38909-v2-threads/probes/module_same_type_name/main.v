import jobs

struct Item {
	n int
}

struct Tag {
	s string
}

fn main() {
	println(jobs.tags(Tag{'q'}, 4))
	println(jobs.both(Tag{'q'})[0].s)
	println(jobs.pairs(Tag{'r'})[0].a.s)
}
