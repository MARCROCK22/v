const inc = add_mut

fn add_mut(mut n []int) ! {
	if n.len > 1 {
		return error('full')
	}
	n << 1000
}

fn main() {
	mut a := [1]
	inc(mut a) or { println(err) }
	inc(mut a) or { println(err) }
	println(a)
}
