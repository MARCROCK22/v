type Row = [3]u16

fn plain(f Row) {
	println(sizeof(f))
}

fn changed(mut f Row) {
	f[0] = 2
	println(sizeof(f))
}

fn main() {
	mut r := Row([u16(1), 2, 3]!)
	plain(r)
	changed(mut r)
}
