module re

interface Err {
	code() int
	msg() string
}

struct E {}

fn (e E) code() int {
	return 500
}

fn (e E) msg() string {
	return 'private'
}

const errs = Err(E{})
const fns = helper
const table = {
	'a': 1
}

fn helper(s string) int {
	return 1000
}

pub fn total() int {
	return errs.code() + fns('a') + table['a']
}
