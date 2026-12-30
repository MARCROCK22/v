module main

import math
import os
import time


fn main() {
	$if math.max_i32 == 2147483647 {
		println('max')
	}
	$if os.path_separator == '/' {
		println('separator')
	}
	$if os.o_rdonly == 0 {
		println('rdonly')
	}
	$if time.days_per_400_years == 146097 {
		println('days')
	} $else {
		println('other')
	}
	println(os.path_separator + math.max_i32.str() + time.days_per_400_years.str())
}
