import m

fn main() {
	find := fn (n int) ?int {
		return n + 90
	}
	println(m.Box{}.n)
	println(find(1) or { 0 })
}
