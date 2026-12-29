module m

pub struct Ver {
pub:
	n int
}

fn show[T](value T) string {
	return 'show ${value}'
}

pub fn (a Ver) == (b Ver) bool {
	return show(a.n) == show(b.n)
}
