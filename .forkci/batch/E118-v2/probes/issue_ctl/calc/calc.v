module calc

fn add_mut(mut n []int) {
	n << 1000
}

pub fn get() []int {
	mut a := [1]
	inc := add_mut
	inc(mut a)
	return a
}
