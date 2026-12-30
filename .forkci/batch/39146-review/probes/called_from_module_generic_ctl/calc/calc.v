module calc

pub const inc = add_mut

pub fn add_mut(mut l []int) {
	l << 7
}

pub fn each[T](items []T, mut l []int) {
	for _ in items {
		add_mut(mut l)
	}
}
