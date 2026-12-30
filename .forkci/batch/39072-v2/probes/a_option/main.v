type Items = []?int

fn main() {
	mut a := Items([?int(1), none])
	println((a.first() or { 0 }) + 1)
}
