import m

fn show(n u64) {
	sum := 1.5
	a := [u64(m.back), n, n + n]!
	println(a)
	println(sum)
	unsafe {
		mut static kept := m.back + 1
		println(kept)
	}
}

fn main() {
	show(300)
	show(1)
}
