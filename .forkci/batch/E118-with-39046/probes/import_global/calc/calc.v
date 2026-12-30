module calc

pub __global hook = add_mut

pub fn add_mut(mut n []int) {
	n << 1000
}
