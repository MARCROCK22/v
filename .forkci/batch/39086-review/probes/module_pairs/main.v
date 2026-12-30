import jobs

struct Item {
	n int
}

struct Tag {
	s string
}

fn main() {
	println(jobs.pairs('s')[0].b)
	println(jobs.pairs(Item{5})[0].a.n)
}
