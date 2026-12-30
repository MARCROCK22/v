module m

fn find(n int) ?int {
	return if n > 0 { n } else { none }
}

pub struct Box {
pub:
	n int = find(5) or { 0 }
}
