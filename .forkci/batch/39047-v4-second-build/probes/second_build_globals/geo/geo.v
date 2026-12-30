module geo

__global counter = $zero(int)
__global label = $zero(string)

pub fn count() int {
	counter++
	return counter
}

pub fn text_len() int {
	return label.len
}
