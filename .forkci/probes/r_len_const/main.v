module main

import util
import nums
import re

fn main() {
	println(util.len)
	println(nums.len)
	println(re.total())
	a := [util.len]!
	println(a)
	b := [nums.len]int{}
	println(b.len)
	println('${util.len} ${nums.len}')
	x := util.len + 1
	println(x)
}
