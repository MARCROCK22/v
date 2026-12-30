module calc

const inc = add_thousand

fn add_thousand(n int) int {
	return n + 1000
}

pub struct Box[T] {
pub:
	v T
}

pub fn (b Box[T]) text() string {
	return '${b.v} ${inc(1)} ${[1, 2].map(inc)}'
}

pub fn get() string {
	return Box[string]{
		v: 'own'
	}.text()
}
