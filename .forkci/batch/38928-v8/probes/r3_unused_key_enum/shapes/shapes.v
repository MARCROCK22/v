module shapes

pub enum Mode {
	off
	on
}

pub struct Square {}

pub type Shape = map[[2]Mode]string | Square

pub fn hello() string {
	return "hello"
}
