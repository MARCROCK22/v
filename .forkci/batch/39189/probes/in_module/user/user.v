module user

import calc

pub fn run() int {
	t := spawn calc.inc(1)
	return t.wait()
}
