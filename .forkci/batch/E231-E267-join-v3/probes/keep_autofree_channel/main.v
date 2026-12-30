fn main() {
	ch := chan string{cap: 2}
	ch <- 'a'.repeat(3)
	ch.close()
	for _ in 0 .. 2 {
		println(<-ch or { 'none'.repeat(1) })
	}
}
