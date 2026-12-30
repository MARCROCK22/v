module calc

const plus = add_thousand

fn add_thousand(n int) int {
	return n + 1000
}

pub struct Box[T] {
pub:
	v T
}

pub fn (b Box[T]) text() string {
	return '${b.v} ${plus(1)} ${[1, 2].map(plus)}'
}

pub fn get() string {
	return Box[string]{
		v: 'own'
	}.text()
}
