module lib

pub struct Own {
pub:
	n int
}

pub fn Own.new() Own {
	return Own{4}
}

pub fn (o Own) twin() Own {
	return Own.new()
}
