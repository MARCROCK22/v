module zone

const text = $embed_file('zone.txt').to_string()

struct State {
mut:
	number ?int
}

const state = &State{}

pub fn number() int {
	mut s := unsafe { state }
	return s.number or {
		s.number = text.len
		text.len
	}
}
