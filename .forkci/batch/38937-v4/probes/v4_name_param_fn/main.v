import m

fn show(twice fn (int) int) string {
	n := m.Fn{}.v
	return "${n} " + m.Box{}.s() + " ${twice(1)}"
}

fn main() {
	println(show(fn (n int) int {
		return n + 100
	}))
}
