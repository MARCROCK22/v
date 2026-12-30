import m

fn main() {
	other := fn () int {
		return 99
	}
	println(m.Box{}.n)
	println(other())
}
