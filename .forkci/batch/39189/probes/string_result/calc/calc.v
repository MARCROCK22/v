module calc

pub const describe = text_of

fn text_of(n int, unit string) string {
	return '${n} ${unit}'
}
