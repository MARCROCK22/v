const n = u8(200)
const sum = n + n
const size = int(sum)

fn main() {
	mut a := [size]int{}
	mut b := [sum]int{}
	for i in 0 .. size {
		a[i] = i
		b[i] = i
	}
	println(a.len)
	println(size)
	println(a[size - 1] + b[sum - 1])
}
