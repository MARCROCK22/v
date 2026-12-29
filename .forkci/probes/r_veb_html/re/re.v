module re

struct Texts {
	names map[string]int
}

const texts = Texts{}

pub fn total() int {
	return texts.names.len
}
