module pipe

pub struct Item {
pub:
	n int
}

pub fn through[T](x T) []T {
	c := chan []T{cap: 1}
	c <- [x, x]
	return <-c
}

pub fn items(n int) []Item {
	return through(Item{n})
}
