import m

fn main() {
	first := fn () int {
		return 99
	}
	f := fn [first] () int {
		return m.Box{}.n * 100 + first()
	}
	println(f())
}
