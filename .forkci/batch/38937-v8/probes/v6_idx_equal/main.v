import m

fn main() {
	println(m.Box{}.v == m.idx())
	println(m.Box{}.v != m.idx_circle())
}
