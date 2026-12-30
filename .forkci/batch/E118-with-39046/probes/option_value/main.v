const inc = add_mut

fn add_mut(mut n []int) ?int {
	if n.len > 1 {
		return none
	}
	n << 1000
	return n.len
}

fn main() {
	mut a := [1]
	println(inc(mut a) or { -1 })
	if n := inc(mut a) {
		println(n)
	} else {
		println('none')
	}
}
