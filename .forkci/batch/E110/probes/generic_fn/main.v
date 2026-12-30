import m

fn main() {
	pick := fn (n int) int {
		return n + 90
	}
	println(m.Box{}.n)
	println(pick(1))
}
