module work

pub struct Item {
pub:
	n int
}

pub struct Job[T] {
pub:
	t thread []T
	u thread []Item
}

pub fn pair[T](x T) []T {
	return [x, x]
}

pub fn items(n int) []Item {
	return [Item{n}]
}

pub fn start[T](x T) Job[T] {
	return Job[T]{
		t: spawn pair(x)
		u: spawn items(7)
	}
}
