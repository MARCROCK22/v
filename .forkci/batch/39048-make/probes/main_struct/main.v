import boxes
import sizes as lib

struct Box {
	n int = lib.size
}

fn main() {
	println(boxes.read[Box](boxes.Local{99}).n)
}
