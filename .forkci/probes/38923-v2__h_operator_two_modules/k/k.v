module k

pub struct V {
pub:
	n int
}

fn show[T](value T) string {
	return 'show ${value}'
}

pub fn (a V) == (b V) bool {
	return show(a.n) == show(b.n)
}

