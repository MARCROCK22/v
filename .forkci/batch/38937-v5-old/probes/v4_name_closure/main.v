import m



fn main() {
	size := 'mine'
	f := fn [size] () string {
		return m.Box{}.s() + ' ${size}'
	}
	println(f())
}
