module zone

__global counter = 5

pub const names = ['low']

pub fn bump() int {
	counter++
	return counter
}
