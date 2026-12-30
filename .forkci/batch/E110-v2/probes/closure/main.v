import m

fn main() {
	k := 99
	first := fn [k] () int {
		return k
	}
	println(m.Box{}.n)
	println(first())
}
