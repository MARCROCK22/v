module m

fn first() int {
	return 3
}

pub struct Box {
pub:
	n int = if first() == 3 { first() } else { 0 }
}
