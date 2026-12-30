module m

fn pick[T](x T) T {
	return x
}

pub struct Box {
pub:
	n int = pick[int](3)
}
