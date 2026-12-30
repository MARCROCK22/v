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
	f := fn (n int) []int {
		return [n, n]
	}
	ts := [spawn f(1), spawn f(2)]
	println(ts.wait())
}
