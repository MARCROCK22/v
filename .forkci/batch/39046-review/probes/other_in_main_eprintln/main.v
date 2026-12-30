import calc

const eprintln = add

fn add(n int) int {
	return n + 1000
}

fn main() {
	calc.unused()
	println(eprintln(1))
}
