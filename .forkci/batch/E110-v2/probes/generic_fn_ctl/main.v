import m

fn main() {
	other := fn (n int) int {
		return n + 90
	}
	println(m.Box{}.n)
	println(other(1))
}
