type Ids = []int

fn ids(n int) Ids {
	return [n, n]
}

fn maybe(n int) ?[]int {
	return [n, n]
}

fn words(n int) (string, []int) {
	return 'w', [n]
}

struct Host {
	n int
}

fn (h Host) list() []int {
	return [h.n]
}

fn main() {
	ts := [spawn maybe(1), spawn maybe(2)]
	r := ts.wait() or { [][]int{} }
	println(r)
}
