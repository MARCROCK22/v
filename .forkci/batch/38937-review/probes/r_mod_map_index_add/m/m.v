module m

const table = {
	'a': 1
}

const size = 3

pub struct Box {
pub:
	k int
	v int = table['a'] + size
}
