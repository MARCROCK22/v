const inc = add_mut

fn add_mut(mut l []int) int {
	l << 7
	return l.len
}

fn last(mut l []int) int {
	return add_mut(mut l)
}

fn main() {
	mut l := []int{}
	a := add_mut(mut l) + add_mut(mut l) * 10
	if add_mut(mut l) == 3 {
		println('three')
	}
	m := match add_mut(mut l) {
		4 { 'four' }
		else { 'other' }
	}
	n := last(mut l)
	println('${a} ${m} ${n}')
}
