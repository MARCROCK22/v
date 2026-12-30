module m

const items = ['b', 'a']

pub struct Config {
pub:
	n int = items.first().len
}

pub fn conf() string {
	return '${Config{}.n}'
}
