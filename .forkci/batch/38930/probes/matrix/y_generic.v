module main

fn y_generic_use[T](value T) {
	for _ in 0 .. 3 {
		cb := fn [value] () string {
			return '<${value}>'
		}
		check(cb().len >= 3, 1)
	}
}

fn case_y_generic(round int) {
	y_generic_use('r${round}')
	y_generic_use(round)
}
