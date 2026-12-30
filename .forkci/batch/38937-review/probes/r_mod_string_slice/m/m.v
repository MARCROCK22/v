module m

const name = 'abc'

pub struct Box {
pub:
	k int
	v string = name[1..]
}
