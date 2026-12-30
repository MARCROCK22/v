const bit = 40

@[flag]
enum Perm as u64 {
	a
	b = bit
}

fn main() {
	println(u64(Perm.b))
}
