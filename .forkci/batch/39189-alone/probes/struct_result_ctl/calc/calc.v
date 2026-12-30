module calc

pub fn make(n int) Box {
	return make_box(n)
}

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
