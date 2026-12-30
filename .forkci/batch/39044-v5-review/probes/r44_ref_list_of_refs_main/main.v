struct Holder {
	at &int
}

fn read(p &int) int {
	return *p
}

fn main() {
	mut nums := [1, 2]
	for mut x in nums {
		mut refs := []&int{}
		refs << x
		x += 10
		println(*refs[0])
	}
}
