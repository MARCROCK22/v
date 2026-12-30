fn main() {
	mut a := [?int(1), ?int(none)]
	if a[0] != none {
		a[0]++
		println(a[0] or { -1 })
	}
	println(a.map(it or { -1 }))
}
