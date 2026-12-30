const a = $if linux { 'l' } $else { 'o' }
const b = $if windows { 1 } $else { 2 }

fn main() {
	println('${a} ${b}')
}
