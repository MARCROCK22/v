module main

import cache { triple }
import re

fn main() {
	println(re.len())
	println(triple(4))
	println([1, 2].map(triple(it)))
}
