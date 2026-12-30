struct Holder {
	at &int
}

fn read(p &int) int {
	return *p
}

fn main() {
	mut nums := [1, 2]
	for mut x in nums {
		at := unsafe { &x }
		x += 10
		println(*at)
	}
}
