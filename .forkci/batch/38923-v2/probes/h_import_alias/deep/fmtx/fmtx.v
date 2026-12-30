module fmtx

fn show[T](value T) string {
	return 'show ${value}'
}

pub fn text(n int) string {
	return show(n)
}
