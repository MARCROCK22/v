module user

import calc

pub fn run[T](value T) string {
	t := spawn calc.inc(1)
	return '${value} ${t.wait()}'
}
