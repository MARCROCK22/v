@[has_globals]
module store

pub __global counter = 1

pub fn count[T](x T) T {
	counter++
	counter += 2
	return x
}
