module main

@[manualfree]
fn z_manualfree_use(round int) {
	text := 'r${round}'
	cb := fn [text] () int {
		return text.len
	}
	check(cb() == 2, 1)
}

fn case_z_manualfree(round int) {
	z_manualfree_use(round)
}
