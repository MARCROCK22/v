module m

const name = 'abc'

pub struct Box {
pub:
	k int
	v u8 = name[9] or { `z` }
}
