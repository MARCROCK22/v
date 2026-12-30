module calc

const eprintln = text

fn text(e IError) int {
	return e.msg().len
}

fn maybe(n int) !int {
	if n < 0 {
		return error('negative')
	}
	return n
}

pub fn get() int {
	return maybe(-1) or { eprintln(err) }
}
