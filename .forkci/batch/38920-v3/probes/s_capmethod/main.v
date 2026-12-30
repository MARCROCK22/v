module main



@[typedef]
struct C.H {
	Run int
}

#insert "@VMODROOT/h.h"

fn main() {
	c := C.H{}
	println((c).Run)
}
