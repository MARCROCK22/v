fn work(n int) int {
	return n + 1
}



fn main() {
	x := spawn work(3)
	println(x.wait())
}
