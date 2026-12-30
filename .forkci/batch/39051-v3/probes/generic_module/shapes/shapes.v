module shapes

pub struct Item {
pub:
	n int = 3
}

fn twice[T](x T) []T {
	return [x, x]
}

fn items[T](_ T) []Item {
	return [Item{}, Item{}]
}

pub fn start[T](x T) thread []T {
	return spawn twice[T](x)
}

pub fn start_items[T](x T) thread []Item {
	return spawn items[T](x)
}

pub fn wait_for[T](t thread []T) []T {
	return t.wait()
}
