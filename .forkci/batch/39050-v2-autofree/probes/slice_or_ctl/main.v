fn main() {
	a := ['a', 'b']
	println(a[5..7] or { ['none'] })
	println(a[0..1] or { ['none'] })
}
