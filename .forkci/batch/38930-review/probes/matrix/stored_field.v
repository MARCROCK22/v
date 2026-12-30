module main

struct StoredFieldHolder {
mut:
	name string
}

fn stored_field_f(mut h StoredFieldHolder, round int) {
	text := 'r0'
	cb := fn [text, mut h] () {
		h.name = text
	}
	cb()
}

fn case_stored_field(round int) {
	mut h := StoredFieldHolder{}
	stored_field_f(mut h, round)
	check(h.name == '' || h.name == 'r0', 1)
}
