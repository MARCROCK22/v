struct Holder {
	at &int
}

fn read(p &int) int {
	return *p
}

fn main() {
	mut nums := [1, 2]
	for mut x in nums {
		mut refs := map[string]&int{}
		refs['k'] = x
		x += 10
		println(*(refs['k'] or { x }))
	}
}
