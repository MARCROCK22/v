type Row = [sizeof(u32)]int

fn main() {
	r := Row{init: 7}
	println(r[3])
}
