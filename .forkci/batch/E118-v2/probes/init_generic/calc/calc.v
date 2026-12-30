module calc

fn add_all[T](mut n []T) {
	n << n[0]
}

pub const act = add_all[int]
