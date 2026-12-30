module main

fn case_v_option_none(round int) {
	maybe := if round == 1 { ?string(none) } else { ?string('r${round}') }
	for _ in 0 .. 3 {
		cb := fn [maybe] () int {
			value := maybe or { return 0 }
			return value.len
		}
		check(cb() == if round == 1 { 0 } else { 2 }, 1)
	}
}
