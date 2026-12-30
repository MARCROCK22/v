module page

import cache

const limit = 2
const word = 'page'
const nums = [4, 5]

fn conv(n int) int {
	return n + 1
}

struct L {
	clear fn (int) int = unsafe { nil }
}

pub fn show(names []string) string {
	return $tmpl('page.txt')
}
