import m

const size = 'mine'

fn main() {
	k := 4
	f := fn [k] () int {
		return m.Box{}.v(k)
	}
	println(f())
	println(size)
}
