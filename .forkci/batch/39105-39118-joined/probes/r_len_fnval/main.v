module main

import util
import re

fn run(f fn () int) int {
	return f()
}

fn main() {
	f := util.len
	println(f())
	println(run(util.len))
	println(re.total())
}
