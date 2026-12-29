module main

import errs
import errs as fns
import errs as table
import re

struct L {
	code fn (int) int = unsafe { nil }
	msg  fn (int) int = unsafe { nil }
}

fn main() {
	println(re.total())
	println(errs.code())
	println(errs.msg())
	println(fns.code())
	println(table.keys())
	println(table.clone())
	println(table.msg())
	println(errs.code().str() + errs.msg())
}
