fn main() {
	a := ['alpha', 'beta', 'alpha']!
	beta := 'be' + 'ta'
	alpha := 'al' + 'pha'
	println(a.index(beta))
	println(a.last_index(alpha))
	println(a.contains(beta))
	println(a.contains('gamma'))
}
