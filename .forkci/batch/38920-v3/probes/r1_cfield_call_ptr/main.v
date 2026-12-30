module main

@[typedef]
struct C.H {
	Run fn (i32) i32
	low fn (i32) i32
}

#insert "@VMODROOT/h.h"

fn tw(n i32) i32 {
	return n * 2
}

fn main() {
	c := C.H{
		Run: tw
		low: tw
	}
	p := &c
	println((p).Run(4))
}
