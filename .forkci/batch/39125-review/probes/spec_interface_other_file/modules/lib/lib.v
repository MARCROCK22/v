module lib

// helper returns the number of the WORD
fn helper() int {
	return 1
}

pub fn once(x u32) u32 {
	c := Counter{}
	return c.step(x) + u32(helper())
}
