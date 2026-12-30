fn main() {
	eprintln := fn (n int) int {
		return n + 1
	}
	show(eprintln(4))
}
