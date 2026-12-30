module shapes

pub struct Dot {
pub:
	x int
}

pub struct Square {}

pub type Shape = map[[2]Dot]string | Square

pub fn hello() string {
	return "hello"
}
