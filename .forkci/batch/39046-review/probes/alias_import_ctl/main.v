import calc as tools

fn inc(n int) int {
	return n + 1
}

fn add_thousand(n int) int {
	return n + 5
}

fn main() {
	println(tools.plus(1))
	println(tools.get())
	println(inc(1))
	println(add_thousand(1))
}
