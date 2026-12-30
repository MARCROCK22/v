import calc { inc }

fn own_add_thousand(n int) int {
	return n + 5
}

fn main() {
	println(inc(1))
	println(own_add_thousand(1))
}
