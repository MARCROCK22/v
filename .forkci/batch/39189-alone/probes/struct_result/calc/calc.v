module calc

pub const make = make_box

pub struct Box {
pub:
	n    int
	name string
}

fn make_box(n int) Box {
	return Box{
		n:    n
		name: 'box'
	}
}
