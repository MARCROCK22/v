module calc

pub fn describe(n int, unit string) string {
	return text_of(n, unit)
}

fn text_of(n int, unit string) string {
	return '${n} ${unit}'
}
