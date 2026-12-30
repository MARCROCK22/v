module main

fn use_4() int {
	mut n := 0
	$if chosen_0 == 1 {
		n = n * 2 + 1
	} $else {
		n = n * 2
	}
	$if chosen_1 == 1 {
		n = n * 2 + 1
	} $else {
		n = n * 2
	}
	$if chosen_2 == 1 {
		n = n * 2 + 1
	} $else {
		n = n * 2
	}
	$if chosen_3 == 1 {
		n = n * 2 + 1
	} $else {
		n = n * 2
	}
	$if chosen_4 == 1 {
		n = n * 2 + 1
	} $else {
		n = n * 2
	}
	$if chosen_5 == 1 {
		n = n * 2 + 1
	} $else {
		n = n * 2
	}
	return n
}
