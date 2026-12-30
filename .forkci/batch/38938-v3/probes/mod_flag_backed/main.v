import m

@[flag]
enum Perm as u64 {
	a
	b = m.bit
}

fn main() {
	println(u64(Perm.b))
}
