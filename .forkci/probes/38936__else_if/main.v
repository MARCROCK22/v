module main

import shape


fn main() {
	$if shape.size == 1 {
		println('one')
	} $else $if shape.size == 5 {
		println('five')
	} $else {
		println('other')
	}
	$if linux && shape.size == 1 {
		println('one')
	} $else $if shape.off {
		println('off')
	} $else $if shape.Num is string {
		println('string')
	} $else {
		println('last')
	}
	$if windows {
		println('windows')
	} $else $if shape.on {
		println('on')
	}
	$if shape.on {
		$if shape.size == 5 {
			$if !shape.off {
				println('nested')
			}
		}
	} $else $if shape.size == 5 {
		println('wrong')
	}
	$if shape.off {
		println('wrong')
	}
	$if shape.off {
	} $else {
		println('empty then')
	}
}
