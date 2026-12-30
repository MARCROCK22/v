module main

fn case_plain_two_elements(round int) {
	s := 'r${round}'
	l := [s, s]
	check(l.len == 2 && l[1].len == 2, 1)
	check(s == 'r${round}', 2)
}
