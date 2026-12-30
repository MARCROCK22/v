fn main() {
	mut a := [?int(1), none]
	println((a.first() or { 0 }) + 1)
}
