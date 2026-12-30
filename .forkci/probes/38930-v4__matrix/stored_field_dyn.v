module main

struct StoredFieldDynHolder {
mut:
	name string
}

fn stored_field_dyn_f(mut h StoredFieldDynHolder, round int) {
	text := 'r${round}'
	for _ in 0 .. 2 {
		cb := fn [text, mut h] () {
			h.name = text
		}
		cb()
	}
	check(text == 'r${round}', 1)
}

fn case_stored_field_dyn(round int) {
	mut h := StoredFieldDynHolder{}
	stored_field_dyn_f(mut h, round)
	check(h.name == '' || h.name == 'r${round}', 2)
}
