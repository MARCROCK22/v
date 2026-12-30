module main

struct YHandler {
	run fn () int = unsafe { nil }
}

fn case_y_struct_field_fn(round int) {
	text := 'r${round}'
	for _ in 0 .. 3 {
		h := YHandler{
			run: fn [text] () int {
				return text.len
			}
		}
		check(h.run() == 2, 1)
	}
	check(text == 'r${round}', 1)
}
