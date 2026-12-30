struct Holder {
	at &int
}

fn read(p &int) int {
	return *p
}

fn main() {
	mut nums := [1, 2]
	for mut x in nums {
		z := 7
		mut keep := unsafe { &z }
		keep = unsafe { x }
		x += 10
		println(*keep)
	}
}
