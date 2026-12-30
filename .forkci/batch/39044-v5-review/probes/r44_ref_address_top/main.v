struct Holder {
	at &int
}

fn read(p &int) int {
	return *p
}

mut nums := [1, 2]
for mut x in nums {
	at := unsafe { &x }
	x += 10
	println(*at)
}
