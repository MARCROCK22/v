const inc = add_mut

fn add_mut(mut n []int, mut m []int) {
	n << m.len
	m << n.len
}

fn main() {
	mut a := [1]
	mut b := [2, 3]
	inc(mut a, mut b)
	println(a)
	println(b)
}
