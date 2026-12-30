import math
import os
import time

fn read(s &string) int {
	return s.len
}

fn main() {
	println(math.pi > 3)
	println(read(&os.path_separator))
	println(time.days_in_year)
	w := os.wd_at_startup
	println(w.len > 0)
}
