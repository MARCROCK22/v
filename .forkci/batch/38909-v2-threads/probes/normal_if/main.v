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
	t := if ids(1).len == 2 { spawn maybe(4) } else { spawn maybe(5) }
	r := t.wait() or { [0] }
	println(r)
}
