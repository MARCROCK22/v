module m

fn first() int {
	return 3
}

pub struct Box {
pub:
	n string = '<${first()}>'
}
