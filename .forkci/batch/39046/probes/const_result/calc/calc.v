module calc

const inc = add_checked

fn add_checked(n int) !int {
	if n < 0 {
		return error('negative')
	}
	return n + 1000
}

pub fn get(n int) string {
	v := inc(n) or { return err.msg() }
	return v.str()
}

pub fn pass(n int) !int {
	return inc(n)! + 1
}
