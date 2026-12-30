import jobs

struct Item {
	n int
}

struct Tag {
	s string
}

fn main() {
	println(jobs.all(fn (n int) []int {
		return [n, n]
	}, [1, 2]))
	println(jobs.all(fn (i Item) []Item {
		return [i]
	}, [Item{4}])[0][0].n)
}
