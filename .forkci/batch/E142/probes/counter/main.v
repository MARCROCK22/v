struct Box {
	v fn () fn () int = fn () fn () int {
		mut i := 0
		return fn [mut i] () int {
			i++
			return i
		}
	}
}

fn main() {
	b := Box{}
	f := b.v()
	g := b.v()
	f()
	println(f())
	println(g())
}
