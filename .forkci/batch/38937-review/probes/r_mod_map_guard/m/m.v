module m

const table = {
	'a': 1
}

pub struct Box {
pub:
	k int
	v int = if x := table['a'] { x } else { 0 }
}
