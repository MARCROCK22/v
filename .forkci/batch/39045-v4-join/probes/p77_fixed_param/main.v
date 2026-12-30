fn plain(f [3]u16) {
	println(sizeof(f))
	println(sizeof(f[0]))
}

fn main() {
	mut f := [u16(1), 2, 3]!
	plain(f)
	g := fn (f [3]u16) u32 {
		return sizeof(f)
	}
	println(g(f))
}
