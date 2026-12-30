const inc = add_mut

fn add_mut(mut l []int) int {
	l << 7
	return l.len
}

fn last(mut l []int) int {
	return inc(mut l)
}

fn main() {
	mut l := []int{}
	a := inc(mut l) + inc(mut l) * 10
	if inc(mut l) == 3 {
		println('three')
	}
	m := match inc(mut l) {
		4 { 'four' }
		else { 'other' }
	}
	n := last(mut l)
	println('${a} ${m} ${n}')
}
