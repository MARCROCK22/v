module geo

__global counter = 0
__global label = ''

pub fn count() int {
	counter++
	return counter
}

pub fn text_len() int {
	return label.len
}
