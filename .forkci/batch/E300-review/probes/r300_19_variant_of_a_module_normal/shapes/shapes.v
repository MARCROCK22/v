module shapes

pub struct Circle {
pub:
	size int
}

pub struct Disk {
pub:
	width int
}

pub type Shape = Circle | Disk
