const inc = add_thousand

fn add_thousand(n int) int {
	return n + 1000
}

fn main() {
	t := spawn inc(1)
	println(t.wait())
}
