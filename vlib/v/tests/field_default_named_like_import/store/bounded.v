module store

import limits

const lessen = subtract_one

fn subtract_one(n int) int {
	return n - 1
}

// Bounded has defaults that read names of a module that only this file imports.
pub struct Bounded {
pub:
	size   int    = limits.size
	count  int    = limits.words.len
	last   string = limits.words.last()
	high   int    = limits.span.high
	width  int    = limits.span.width()
	text   string = '${limits.size} ${limits.span.low}'
	grown  int    = limits.enlarge(limits.size)
	shrunk int    = lessen(3)
	spare  int    = limits.spare.high
}
