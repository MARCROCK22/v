import m



fn main() {
	o := m.Box{k: 1, c: 2}
	println(m.Box{...o, k: 3}.s())
	println(m.Box{...m.Box{}, k: 4}.s())
}
