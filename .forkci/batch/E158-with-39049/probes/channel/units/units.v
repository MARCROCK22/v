module units

pub type Degree = f64

pub fn send[T](a T) T {
	ch := chan T{cap: 1}
	ch <- a
	return <-ch
}
