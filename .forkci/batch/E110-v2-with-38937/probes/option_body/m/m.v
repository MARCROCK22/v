module m

fn first() int {
	return 3
}

fn find(n int) ?int {
	return if n > 0 { n } else { none }
}

pub struct Box {
pub:
	n int = find(0) or { first() }
}
