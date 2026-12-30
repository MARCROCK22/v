module calc

const inc = add_mut

fn add_mut(mut n []int) {
	n << 1000
}

pub fn get() []int {
	mut a := [1]
	inc(mut a)
	return a
}
