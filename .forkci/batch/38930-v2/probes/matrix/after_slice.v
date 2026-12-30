module main


fn case_after_slice(round int) {
	v := mk(round)[0..1]
	{
		cb := fn [v] () int {
			return v.len
		}
		check(cb() == 1, 1)
	}
	check(v.len == 1, 1)
}
