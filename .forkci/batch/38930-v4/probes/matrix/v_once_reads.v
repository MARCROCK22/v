module main

fn case_v_once_reads(round int) {
	for k in 0 .. 3 {
		text := 'r${k}${round}'
		cb := fn [text] () int {
			return text.len
		}
		check(cb() == 3, 1)
	}
}
