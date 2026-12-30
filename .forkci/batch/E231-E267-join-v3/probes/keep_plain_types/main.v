fn main() {
	a := ['x']
	b := [1.5]
	c := [{
		'k': 1
	}]
	println(a[0] or { 'none' })
	println(a[1] or { 'none' })
	println(b[0] or { 0.0 })
	println(c[0] or { map[string]int{} })
	println(c[1] or { map[string]int{} })
}
