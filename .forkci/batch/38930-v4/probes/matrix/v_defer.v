module main

fn v_defer_use(round int) {
	text := 'r${round}'
	defer {
		a := fn [text] () int {
			return text.len
		}
		b := fn [text] () int {
			return text.len
		}
		check(a() + b() == 4, 1)
	}
	check(text == 'r${round}', 2)
}

fn case_v_defer(round int) {
	v_defer_use(round)
}
