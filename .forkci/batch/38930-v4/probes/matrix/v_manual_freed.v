module main

@[manualfree]
fn v_manual_freed_f(round int) {
	text := 'r${round}'
	cb := fn [text] () int {
		return text.len
	}
	check(cb() == 2, 1)
	copy := text.clone()
	check(copy == 'r${round}', 2)
	unsafe { copy.free() }
}

fn case_v_manual_freed(round int) {
	v_manual_freed_f(round)
}
