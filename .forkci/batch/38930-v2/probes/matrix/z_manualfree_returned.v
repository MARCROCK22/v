module main

@[manualfree]
fn z_manualfree_make(round int) fn () int {
	text := 'r${round}'
	return fn [text] () int {
		return text.len
	}
}

fn case_z_manualfree_returned(round int) {
	f := z_manualfree_make(round)
	check(f() == 2, 1)
}
