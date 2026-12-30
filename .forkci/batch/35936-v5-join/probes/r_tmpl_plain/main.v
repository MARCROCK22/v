module main

import cache
import re

fn page() string {
	return $tmpl('t.txt')
}

fn main() {
	println(re.total())
	println(page())
}
