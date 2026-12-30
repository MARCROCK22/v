module main

fn v_guard_find(round int) ?string {
	return if round < 9 { 'r${round}' } else { none }
}

fn case_v_guard(round int) {
	mut kept := ''
	if text := v_guard_find(round) {
		cb := fn [text] () string {
			return text
		}
		kept = cb()
		kept = cb()
	}
	other := v_guard_find(round) or { 'none' }
	for _ in 0 .. 2 {
		cb := fn [other] () int {
			return other.len
		}
		check(cb() == 2, 1)
	}
	check(kept == 'r${round}', 2)
}
