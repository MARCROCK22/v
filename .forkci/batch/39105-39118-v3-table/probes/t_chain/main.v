struct Counter {
mut:
	lengths   int
	functions int
}

fn (mut c Counter) check(name string, constant int, by_name int, in_text int, stored int, stored_length int) {
	if constant == by_name && constant == in_text && stored == stored_length {
		return
	}
	c.lengths++
	if c.lengths < 8 {
		println('${name}: constant ${constant}, lengths ${by_name} ${in_text}, stored ${stored}, its length ${stored_length}')
	}
}

fn (mut c Counter) compare(name string, constant int, function int) {
	if constant == function {
		return
	}
	c.functions++
	if c.functions < 8 {
		eprintln('function: ${name}: constant ${constant}, function ${function}')
	}
}

const i8_a = i8(-100)
const i8_b = i8(127)
const u8_a = u8(200)
const u8_b = u8(7)
const i16_a = i16(-32000)
const i16_b = i16(30)
const u16_a = u16(65200)
const u16_b = u16(8384)
const i32_a = i32(-300)
const i32_b = i32(2147483000)
const u32_a = u32(4294967000)
const u32_b = u32(9)
const i64_a = i64(70000)
const i64_b = i64(-5000000000)
const u64_a = u64(5000000000)
const u64_b = u64(3)
const int_a = int(5)
const int_b = int(-77)
const lit_a = 300
const lit_b = -7
const sum_a = 2 + 3
const sum_b = 40 - 50
const rune_a = rune(97)
const rune_b = rune(9731)
const usize_a = usize(12)
const usize_b = usize(5000000000)
const isize_a = isize(-12)
const isize_b = isize(90)
const char_a = `a`
const char_b = `z`
const size_a = sizeof(u16)
const size_b = sizeof(u64)

const copy0 = (i8_b + u16_b) + i16_b // #0
const size0 = (int((i8_b + u16_b) + i16_b) & 1023) + 1 // #0
const stored0 = (int(copy0) & 1023) + 1 // #0
fn value_0() int { return (int((i8_b + u16_b) + i16_b) & 1023) + 1 } // #0
fn from_copy_0() int { return (int(copy0) & 1023) + 1 } // #0
const copy1 = (i8_b + u16_b) * i16_b // #1
const size1 = (int((i8_b + u16_b) * i16_b) & 1023) + 1 // #1
const stored1 = (int(copy1) & 1023) + 1 // #1
fn value_1() int { return (int((i8_b + u16_b) * i16_b) & 1023) + 1 } // #1
fn from_copy_1() int { return (int(copy1) & 1023) + 1 } // #1
const copy2 = (i8_b + u16_b) / i16_b // #2
const size2 = (int((i8_b + u16_b) / i16_b) & 1023) + 1 // #2
const stored2 = (int(copy2) & 1023) + 1 // #2
fn value_2() int { return (int((i8_b + u16_b) / i16_b) & 1023) + 1 } // #2
fn from_copy_2() int { return (int(copy2) & 1023) + 1 } // #2
const copy3 = (i8_b + u16_b) % i16_b // #3
const size3 = (int((i8_b + u16_b) % i16_b) & 1023) + 1 // #3
const stored3 = (int(copy3) & 1023) + 1 // #3
fn value_3() int { return (int((i8_b + u16_b) % i16_b) & 1023) + 1 } // #3
fn from_copy_3() int { return (int(copy3) & 1023) + 1 } // #3
const copy4 = (i8_b + u16_b) | i16_b // #4
const size4 = (int((i8_b + u16_b) | i16_b) & 1023) + 1 // #4
const stored4 = (int(copy4) & 1023) + 1 // #4
fn value_4() int { return (int((i8_b + u16_b) | i16_b) & 1023) + 1 } // #4
fn from_copy_4() int { return (int(copy4) & 1023) + 1 } // #4
const copy5 = (i8_b - u16_b) + i16_b // #5
const size5 = (int((i8_b - u16_b) + i16_b) & 1023) + 1 // #5
const stored5 = (int(copy5) & 1023) + 1 // #5
fn value_5() int { return (int((i8_b - u16_b) + i16_b) & 1023) + 1 } // #5
fn from_copy_5() int { return (int(copy5) & 1023) + 1 } // #5
const copy6 = (i8_b - u16_b) * i16_b // #6
const size6 = (int((i8_b - u16_b) * i16_b) & 1023) + 1 // #6
const stored6 = (int(copy6) & 1023) + 1 // #6
fn value_6() int { return (int((i8_b - u16_b) * i16_b) & 1023) + 1 } // #6
fn from_copy_6() int { return (int(copy6) & 1023) + 1 } // #6
const copy7 = (i8_b - u16_b) / i16_b // #7
const size7 = (int((i8_b - u16_b) / i16_b) & 1023) + 1 // #7
const stored7 = (int(copy7) & 1023) + 1 // #7
fn value_7() int { return (int((i8_b - u16_b) / i16_b) & 1023) + 1 } // #7
fn from_copy_7() int { return (int(copy7) & 1023) + 1 } // #7
const copy8 = (i8_b - u16_b) % i16_b // #8
const size8 = (int((i8_b - u16_b) % i16_b) & 1023) + 1 // #8
const stored8 = (int(copy8) & 1023) + 1 // #8
fn value_8() int { return (int((i8_b - u16_b) % i16_b) & 1023) + 1 } // #8
fn from_copy_8() int { return (int(copy8) & 1023) + 1 } // #8
const copy9 = (i8_b - u16_b) | i16_b // #9
const size9 = (int((i8_b - u16_b) | i16_b) & 1023) + 1 // #9
const stored9 = (int(copy9) & 1023) + 1 // #9
fn value_9() int { return (int((i8_b - u16_b) | i16_b) & 1023) + 1 } // #9
fn from_copy_9() int { return (int(copy9) & 1023) + 1 } // #9
const copy10 = (i8_b * u16_b) + i16_b // #10
const size10 = (int((i8_b * u16_b) + i16_b) & 1023) + 1 // #10
const stored10 = (int(copy10) & 1023) + 1 // #10
fn value_10() int { return (int((i8_b * u16_b) + i16_b) & 1023) + 1 } // #10
fn from_copy_10() int { return (int(copy10) & 1023) + 1 } // #10
const copy11 = (i8_b * u16_b) * i16_b // #11
const size11 = (int((i8_b * u16_b) * i16_b) & 1023) + 1 // #11
const stored11 = (int(copy11) & 1023) + 1 // #11
fn value_11() int { return (int((i8_b * u16_b) * i16_b) & 1023) + 1 } // #11
fn from_copy_11() int { return (int(copy11) & 1023) + 1 } // #11
const copy12 = (i8_b * u16_b) / i16_b // #12
const size12 = (int((i8_b * u16_b) / i16_b) & 1023) + 1 // #12
const stored12 = (int(copy12) & 1023) + 1 // #12
fn value_12() int { return (int((i8_b * u16_b) / i16_b) & 1023) + 1 } // #12
fn from_copy_12() int { return (int(copy12) & 1023) + 1 } // #12
const copy13 = (i8_b * u16_b) % i16_b // #13
const size13 = (int((i8_b * u16_b) % i16_b) & 1023) + 1 // #13
const stored13 = (int(copy13) & 1023) + 1 // #13
fn value_13() int { return (int((i8_b * u16_b) % i16_b) & 1023) + 1 } // #13
fn from_copy_13() int { return (int(copy13) & 1023) + 1 } // #13
const copy14 = (i8_b * u16_b) | i16_b // #14
const size14 = (int((i8_b * u16_b) | i16_b) & 1023) + 1 // #14
const stored14 = (int(copy14) & 1023) + 1 // #14
fn value_14() int { return (int((i8_b * u16_b) | i16_b) & 1023) + 1 } // #14
fn from_copy_14() int { return (int(copy14) & 1023) + 1 } // #14
const copy15 = (i8_b & u16_b) + i16_b // #15
const size15 = (int((i8_b & u16_b) + i16_b) & 1023) + 1 // #15
const stored15 = (int(copy15) & 1023) + 1 // #15
fn value_15() int { return (int((i8_b & u16_b) + i16_b) & 1023) + 1 } // #15
fn from_copy_15() int { return (int(copy15) & 1023) + 1 } // #15
const copy16 = (i8_b & u16_b) * i16_b // #16
const size16 = (int((i8_b & u16_b) * i16_b) & 1023) + 1 // #16
const stored16 = (int(copy16) & 1023) + 1 // #16
fn value_16() int { return (int((i8_b & u16_b) * i16_b) & 1023) + 1 } // #16
fn from_copy_16() int { return (int(copy16) & 1023) + 1 } // #16
const copy17 = (i8_b & u16_b) / i16_b // #17
const size17 = (int((i8_b & u16_b) / i16_b) & 1023) + 1 // #17
const stored17 = (int(copy17) & 1023) + 1 // #17
fn value_17() int { return (int((i8_b & u16_b) / i16_b) & 1023) + 1 } // #17
fn from_copy_17() int { return (int(copy17) & 1023) + 1 } // #17
const copy18 = (i8_b & u16_b) % i16_b // #18
const size18 = (int((i8_b & u16_b) % i16_b) & 1023) + 1 // #18
const stored18 = (int(copy18) & 1023) + 1 // #18
fn value_18() int { return (int((i8_b & u16_b) % i16_b) & 1023) + 1 } // #18
fn from_copy_18() int { return (int(copy18) & 1023) + 1 } // #18
const copy19 = (i8_b & u16_b) | i16_b // #19
const size19 = (int((i8_b & u16_b) | i16_b) & 1023) + 1 // #19
const stored19 = (int(copy19) & 1023) + 1 // #19
fn value_19() int { return (int((i8_b & u16_b) | i16_b) & 1023) + 1 } // #19
fn from_copy_19() int { return (int(copy19) & 1023) + 1 } // #19
const copy20 = (i8_b | u16_b) + i16_b // #20
const size20 = (int((i8_b | u16_b) + i16_b) & 1023) + 1 // #20
const stored20 = (int(copy20) & 1023) + 1 // #20
fn value_20() int { return (int((i8_b | u16_b) + i16_b) & 1023) + 1 } // #20
fn from_copy_20() int { return (int(copy20) & 1023) + 1 } // #20
const copy21 = (i8_b | u16_b) * i16_b // #21
const size21 = (int((i8_b | u16_b) * i16_b) & 1023) + 1 // #21
const stored21 = (int(copy21) & 1023) + 1 // #21
fn value_21() int { return (int((i8_b | u16_b) * i16_b) & 1023) + 1 } // #21
fn from_copy_21() int { return (int(copy21) & 1023) + 1 } // #21
const copy22 = (i8_b | u16_b) / i16_b // #22
const size22 = (int((i8_b | u16_b) / i16_b) & 1023) + 1 // #22
const stored22 = (int(copy22) & 1023) + 1 // #22
fn value_22() int { return (int((i8_b | u16_b) / i16_b) & 1023) + 1 } // #22
fn from_copy_22() int { return (int(copy22) & 1023) + 1 } // #22
const copy23 = (i8_b | u16_b) % i16_b // #23
const size23 = (int((i8_b | u16_b) % i16_b) & 1023) + 1 // #23
const stored23 = (int(copy23) & 1023) + 1 // #23
fn value_23() int { return (int((i8_b | u16_b) % i16_b) & 1023) + 1 } // #23
fn from_copy_23() int { return (int(copy23) & 1023) + 1 } // #23
const copy24 = (i8_b | u16_b) | i16_b // #24
const size24 = (int((i8_b | u16_b) | i16_b) & 1023) + 1 // #24
const stored24 = (int(copy24) & 1023) + 1 // #24
fn value_24() int { return (int((i8_b | u16_b) | i16_b) & 1023) + 1 } // #24
fn from_copy_24() int { return (int(copy24) & 1023) + 1 } // #24
const copy25 = (i8_b ^ u16_b) + i16_b // #25
const size25 = (int((i8_b ^ u16_b) + i16_b) & 1023) + 1 // #25
const stored25 = (int(copy25) & 1023) + 1 // #25
fn value_25() int { return (int((i8_b ^ u16_b) + i16_b) & 1023) + 1 } // #25
fn from_copy_25() int { return (int(copy25) & 1023) + 1 } // #25
const copy26 = (i8_b ^ u16_b) * i16_b // #26
const size26 = (int((i8_b ^ u16_b) * i16_b) & 1023) + 1 // #26
const stored26 = (int(copy26) & 1023) + 1 // #26
fn value_26() int { return (int((i8_b ^ u16_b) * i16_b) & 1023) + 1 } // #26
fn from_copy_26() int { return (int(copy26) & 1023) + 1 } // #26
const copy27 = (i8_b ^ u16_b) / i16_b // #27
const size27 = (int((i8_b ^ u16_b) / i16_b) & 1023) + 1 // #27
const stored27 = (int(copy27) & 1023) + 1 // #27
fn value_27() int { return (int((i8_b ^ u16_b) / i16_b) & 1023) + 1 } // #27
fn from_copy_27() int { return (int(copy27) & 1023) + 1 } // #27
const copy28 = (i8_b ^ u16_b) % i16_b // #28
const size28 = (int((i8_b ^ u16_b) % i16_b) & 1023) + 1 // #28
const stored28 = (int(copy28) & 1023) + 1 // #28
fn value_28() int { return (int((i8_b ^ u16_b) % i16_b) & 1023) + 1 } // #28
fn from_copy_28() int { return (int(copy28) & 1023) + 1 } // #28
const copy29 = (i8_b ^ u16_b) | i16_b // #29
const size29 = (int((i8_b ^ u16_b) | i16_b) & 1023) + 1 // #29
const stored29 = (int(copy29) & 1023) + 1 // #29
fn value_29() int { return (int((i8_b ^ u16_b) | i16_b) & 1023) + 1 } // #29
fn from_copy_29() int { return (int(copy29) & 1023) + 1 } // #29
const copy30 = (u16_b + i8_b) + i16_b // #30
const size30 = (int((u16_b + i8_b) + i16_b) & 1023) + 1 // #30
const stored30 = (int(copy30) & 1023) + 1 // #30
fn value_30() int { return (int((u16_b + i8_b) + i16_b) & 1023) + 1 } // #30
fn from_copy_30() int { return (int(copy30) & 1023) + 1 } // #30
const copy31 = (u16_b + i8_b) * i16_b // #31
const size31 = (int((u16_b + i8_b) * i16_b) & 1023) + 1 // #31
const stored31 = (int(copy31) & 1023) + 1 // #31
fn value_31() int { return (int((u16_b + i8_b) * i16_b) & 1023) + 1 } // #31
fn from_copy_31() int { return (int(copy31) & 1023) + 1 } // #31
const copy32 = (u16_b + i8_b) / i16_b // #32
const size32 = (int((u16_b + i8_b) / i16_b) & 1023) + 1 // #32
const stored32 = (int(copy32) & 1023) + 1 // #32
fn value_32() int { return (int((u16_b + i8_b) / i16_b) & 1023) + 1 } // #32
fn from_copy_32() int { return (int(copy32) & 1023) + 1 } // #32
const copy33 = (u16_b + i8_b) % i16_b // #33
const size33 = (int((u16_b + i8_b) % i16_b) & 1023) + 1 // #33
const stored33 = (int(copy33) & 1023) + 1 // #33
fn value_33() int { return (int((u16_b + i8_b) % i16_b) & 1023) + 1 } // #33
fn from_copy_33() int { return (int(copy33) & 1023) + 1 } // #33
const copy34 = (u16_b + i8_b) | i16_b // #34
const size34 = (int((u16_b + i8_b) | i16_b) & 1023) + 1 // #34
const stored34 = (int(copy34) & 1023) + 1 // #34
fn value_34() int { return (int((u16_b + i8_b) | i16_b) & 1023) + 1 } // #34
fn from_copy_34() int { return (int(copy34) & 1023) + 1 } // #34
const copy35 = (u16_b - i8_b) + i16_b // #35
const size35 = (int((u16_b - i8_b) + i16_b) & 1023) + 1 // #35
const stored35 = (int(copy35) & 1023) + 1 // #35
fn value_35() int { return (int((u16_b - i8_b) + i16_b) & 1023) + 1 } // #35
fn from_copy_35() int { return (int(copy35) & 1023) + 1 } // #35
const copy36 = (u16_b - i8_b) * i16_b // #36
const size36 = (int((u16_b - i8_b) * i16_b) & 1023) + 1 // #36
const stored36 = (int(copy36) & 1023) + 1 // #36
fn value_36() int { return (int((u16_b - i8_b) * i16_b) & 1023) + 1 } // #36
fn from_copy_36() int { return (int(copy36) & 1023) + 1 } // #36
const copy37 = (u16_b - i8_b) / i16_b // #37
const size37 = (int((u16_b - i8_b) / i16_b) & 1023) + 1 // #37
const stored37 = (int(copy37) & 1023) + 1 // #37
fn value_37() int { return (int((u16_b - i8_b) / i16_b) & 1023) + 1 } // #37
fn from_copy_37() int { return (int(copy37) & 1023) + 1 } // #37
const copy38 = (u16_b - i8_b) % i16_b // #38
const size38 = (int((u16_b - i8_b) % i16_b) & 1023) + 1 // #38
const stored38 = (int(copy38) & 1023) + 1 // #38
fn value_38() int { return (int((u16_b - i8_b) % i16_b) & 1023) + 1 } // #38
fn from_copy_38() int { return (int(copy38) & 1023) + 1 } // #38
const copy39 = (u16_b - i8_b) | i16_b // #39
const size39 = (int((u16_b - i8_b) | i16_b) & 1023) + 1 // #39
const stored39 = (int(copy39) & 1023) + 1 // #39
fn value_39() int { return (int((u16_b - i8_b) | i16_b) & 1023) + 1 } // #39
fn from_copy_39() int { return (int(copy39) & 1023) + 1 } // #39
const copy40 = (u16_b * i8_b) + i16_b // #40
const size40 = (int((u16_b * i8_b) + i16_b) & 1023) + 1 // #40
const stored40 = (int(copy40) & 1023) + 1 // #40
fn value_40() int { return (int((u16_b * i8_b) + i16_b) & 1023) + 1 } // #40
fn from_copy_40() int { return (int(copy40) & 1023) + 1 } // #40
const copy41 = (u16_b * i8_b) * i16_b // #41
const size41 = (int((u16_b * i8_b) * i16_b) & 1023) + 1 // #41
const stored41 = (int(copy41) & 1023) + 1 // #41
fn value_41() int { return (int((u16_b * i8_b) * i16_b) & 1023) + 1 } // #41
fn from_copy_41() int { return (int(copy41) & 1023) + 1 } // #41
const copy42 = (u16_b * i8_b) / i16_b // #42
const size42 = (int((u16_b * i8_b) / i16_b) & 1023) + 1 // #42
const stored42 = (int(copy42) & 1023) + 1 // #42
fn value_42() int { return (int((u16_b * i8_b) / i16_b) & 1023) + 1 } // #42
fn from_copy_42() int { return (int(copy42) & 1023) + 1 } // #42
const copy43 = (u16_b * i8_b) % i16_b // #43
const size43 = (int((u16_b * i8_b) % i16_b) & 1023) + 1 // #43
const stored43 = (int(copy43) & 1023) + 1 // #43
fn value_43() int { return (int((u16_b * i8_b) % i16_b) & 1023) + 1 } // #43
fn from_copy_43() int { return (int(copy43) & 1023) + 1 } // #43
const copy44 = (u16_b * i8_b) | i16_b // #44
const size44 = (int((u16_b * i8_b) | i16_b) & 1023) + 1 // #44
const stored44 = (int(copy44) & 1023) + 1 // #44
fn value_44() int { return (int((u16_b * i8_b) | i16_b) & 1023) + 1 } // #44
fn from_copy_44() int { return (int(copy44) & 1023) + 1 } // #44
const copy45 = (u16_b & i8_b) + i16_b // #45
const size45 = (int((u16_b & i8_b) + i16_b) & 1023) + 1 // #45
const stored45 = (int(copy45) & 1023) + 1 // #45
fn value_45() int { return (int((u16_b & i8_b) + i16_b) & 1023) + 1 } // #45
fn from_copy_45() int { return (int(copy45) & 1023) + 1 } // #45
const copy46 = (u16_b & i8_b) * i16_b // #46
const size46 = (int((u16_b & i8_b) * i16_b) & 1023) + 1 // #46
const stored46 = (int(copy46) & 1023) + 1 // #46
fn value_46() int { return (int((u16_b & i8_b) * i16_b) & 1023) + 1 } // #46
fn from_copy_46() int { return (int(copy46) & 1023) + 1 } // #46
const copy47 = (u16_b & i8_b) / i16_b // #47
const size47 = (int((u16_b & i8_b) / i16_b) & 1023) + 1 // #47
const stored47 = (int(copy47) & 1023) + 1 // #47
fn value_47() int { return (int((u16_b & i8_b) / i16_b) & 1023) + 1 } // #47
fn from_copy_47() int { return (int(copy47) & 1023) + 1 } // #47
const copy48 = (u16_b & i8_b) % i16_b // #48
const size48 = (int((u16_b & i8_b) % i16_b) & 1023) + 1 // #48
const stored48 = (int(copy48) & 1023) + 1 // #48
fn value_48() int { return (int((u16_b & i8_b) % i16_b) & 1023) + 1 } // #48
fn from_copy_48() int { return (int(copy48) & 1023) + 1 } // #48
const copy49 = (u16_b & i8_b) | i16_b // #49
const size49 = (int((u16_b & i8_b) | i16_b) & 1023) + 1 // #49
const stored49 = (int(copy49) & 1023) + 1 // #49
fn value_49() int { return (int((u16_b & i8_b) | i16_b) & 1023) + 1 } // #49
fn from_copy_49() int { return (int(copy49) & 1023) + 1 } // #49
const copy50 = (u16_b | i8_b) + i16_b // #50
const size50 = (int((u16_b | i8_b) + i16_b) & 1023) + 1 // #50
const stored50 = (int(copy50) & 1023) + 1 // #50
fn value_50() int { return (int((u16_b | i8_b) + i16_b) & 1023) + 1 } // #50
fn from_copy_50() int { return (int(copy50) & 1023) + 1 } // #50
const copy51 = (u16_b | i8_b) * i16_b // #51
const size51 = (int((u16_b | i8_b) * i16_b) & 1023) + 1 // #51
const stored51 = (int(copy51) & 1023) + 1 // #51
fn value_51() int { return (int((u16_b | i8_b) * i16_b) & 1023) + 1 } // #51
fn from_copy_51() int { return (int(copy51) & 1023) + 1 } // #51
const copy52 = (u16_b | i8_b) / i16_b // #52
const size52 = (int((u16_b | i8_b) / i16_b) & 1023) + 1 // #52
const stored52 = (int(copy52) & 1023) + 1 // #52
fn value_52() int { return (int((u16_b | i8_b) / i16_b) & 1023) + 1 } // #52
fn from_copy_52() int { return (int(copy52) & 1023) + 1 } // #52
const copy53 = (u16_b | i8_b) % i16_b // #53
const size53 = (int((u16_b | i8_b) % i16_b) & 1023) + 1 // #53
const stored53 = (int(copy53) & 1023) + 1 // #53
fn value_53() int { return (int((u16_b | i8_b) % i16_b) & 1023) + 1 } // #53
fn from_copy_53() int { return (int(copy53) & 1023) + 1 } // #53
const copy54 = (u16_b | i8_b) | i16_b // #54
const size54 = (int((u16_b | i8_b) | i16_b) & 1023) + 1 // #54
const stored54 = (int(copy54) & 1023) + 1 // #54
fn value_54() int { return (int((u16_b | i8_b) | i16_b) & 1023) + 1 } // #54
fn from_copy_54() int { return (int(copy54) & 1023) + 1 } // #54
const copy55 = (u16_b ^ i8_b) + i16_b // #55
const size55 = (int((u16_b ^ i8_b) + i16_b) & 1023) + 1 // #55
const stored55 = (int(copy55) & 1023) + 1 // #55
fn value_55() int { return (int((u16_b ^ i8_b) + i16_b) & 1023) + 1 } // #55
fn from_copy_55() int { return (int(copy55) & 1023) + 1 } // #55
const copy56 = (u16_b ^ i8_b) * i16_b // #56
const size56 = (int((u16_b ^ i8_b) * i16_b) & 1023) + 1 // #56
const stored56 = (int(copy56) & 1023) + 1 // #56
fn value_56() int { return (int((u16_b ^ i8_b) * i16_b) & 1023) + 1 } // #56
fn from_copy_56() int { return (int(copy56) & 1023) + 1 } // #56
const copy57 = (u16_b ^ i8_b) / i16_b // #57
const size57 = (int((u16_b ^ i8_b) / i16_b) & 1023) + 1 // #57
const stored57 = (int(copy57) & 1023) + 1 // #57
fn value_57() int { return (int((u16_b ^ i8_b) / i16_b) & 1023) + 1 } // #57
fn from_copy_57() int { return (int(copy57) & 1023) + 1 } // #57
const copy58 = (u16_b ^ i8_b) % i16_b // #58
const size58 = (int((u16_b ^ i8_b) % i16_b) & 1023) + 1 // #58
const stored58 = (int(copy58) & 1023) + 1 // #58
fn value_58() int { return (int((u16_b ^ i8_b) % i16_b) & 1023) + 1 } // #58
fn from_copy_58() int { return (int(copy58) & 1023) + 1 } // #58
const copy59 = (u16_b ^ i8_b) | i16_b // #59
const size59 = (int((u16_b ^ i8_b) | i16_b) & 1023) + 1 // #59
const stored59 = (int(copy59) & 1023) + 1 // #59
fn value_59() int { return (int((u16_b ^ i8_b) | i16_b) & 1023) + 1 } // #59
fn from_copy_59() int { return (int(copy59) & 1023) + 1 } // #59
const copy60 = (i32_a + u32_a) + lit_a // #60
const size60 = (int((i32_a + u32_a) + lit_a) & 1023) + 1 // #60
const stored60 = (int(copy60) & 1023) + 1 // #60
fn value_60() int { return (int((i32_a + u32_a) + lit_a) & 1023) + 1 } // #60
fn from_copy_60() int { return (int(copy60) & 1023) + 1 } // #60
const copy61 = (i32_a + u32_a) * lit_a // #61
const size61 = (int((i32_a + u32_a) * lit_a) & 1023) + 1 // #61
const stored61 = (int(copy61) & 1023) + 1 // #61
fn value_61() int { return (int((i32_a + u32_a) * lit_a) & 1023) + 1 } // #61
fn from_copy_61() int { return (int(copy61) & 1023) + 1 } // #61
const copy62 = (i32_a + u32_a) / lit_a // #62
const size62 = (int((i32_a + u32_a) / lit_a) & 1023) + 1 // #62
const stored62 = (int(copy62) & 1023) + 1 // #62
fn value_62() int { return (int((i32_a + u32_a) / lit_a) & 1023) + 1 } // #62
fn from_copy_62() int { return (int(copy62) & 1023) + 1 } // #62
const copy63 = (i32_a + u32_a) % lit_a // #63
const size63 = (int((i32_a + u32_a) % lit_a) & 1023) + 1 // #63
const stored63 = (int(copy63) & 1023) + 1 // #63
fn value_63() int { return (int((i32_a + u32_a) % lit_a) & 1023) + 1 } // #63
fn from_copy_63() int { return (int(copy63) & 1023) + 1 } // #63
const copy64 = (i32_a + u32_a) | lit_a // #64
const size64 = (int((i32_a + u32_a) | lit_a) & 1023) + 1 // #64
const stored64 = (int(copy64) & 1023) + 1 // #64
fn value_64() int { return (int((i32_a + u32_a) | lit_a) & 1023) + 1 } // #64
fn from_copy_64() int { return (int(copy64) & 1023) + 1 } // #64
const copy65 = (i32_a - u32_a) + lit_a // #65
const size65 = (int((i32_a - u32_a) + lit_a) & 1023) + 1 // #65
const stored65 = (int(copy65) & 1023) + 1 // #65
fn value_65() int { return (int((i32_a - u32_a) + lit_a) & 1023) + 1 } // #65
fn from_copy_65() int { return (int(copy65) & 1023) + 1 } // #65
const copy66 = (i32_a - u32_a) * lit_a // #66
const size66 = (int((i32_a - u32_a) * lit_a) & 1023) + 1 // #66
const stored66 = (int(copy66) & 1023) + 1 // #66
fn value_66() int { return (int((i32_a - u32_a) * lit_a) & 1023) + 1 } // #66
fn from_copy_66() int { return (int(copy66) & 1023) + 1 } // #66
const copy67 = (i32_a - u32_a) / lit_a // #67
const size67 = (int((i32_a - u32_a) / lit_a) & 1023) + 1 // #67
const stored67 = (int(copy67) & 1023) + 1 // #67
fn value_67() int { return (int((i32_a - u32_a) / lit_a) & 1023) + 1 } // #67
fn from_copy_67() int { return (int(copy67) & 1023) + 1 } // #67
const copy68 = (i32_a - u32_a) % lit_a // #68
const size68 = (int((i32_a - u32_a) % lit_a) & 1023) + 1 // #68
const stored68 = (int(copy68) & 1023) + 1 // #68
fn value_68() int { return (int((i32_a - u32_a) % lit_a) & 1023) + 1 } // #68
fn from_copy_68() int { return (int(copy68) & 1023) + 1 } // #68
const copy69 = (i32_a - u32_a) | lit_a // #69
const size69 = (int((i32_a - u32_a) | lit_a) & 1023) + 1 // #69
const stored69 = (int(copy69) & 1023) + 1 // #69
fn value_69() int { return (int((i32_a - u32_a) | lit_a) & 1023) + 1 } // #69
fn from_copy_69() int { return (int(copy69) & 1023) + 1 } // #69
const copy70 = (i32_a * u32_a) + lit_a // #70
const size70 = (int((i32_a * u32_a) + lit_a) & 1023) + 1 // #70
const stored70 = (int(copy70) & 1023) + 1 // #70
fn value_70() int { return (int((i32_a * u32_a) + lit_a) & 1023) + 1 } // #70
fn from_copy_70() int { return (int(copy70) & 1023) + 1 } // #70
const copy71 = (i32_a * u32_a) * lit_a // #71
const size71 = (int((i32_a * u32_a) * lit_a) & 1023) + 1 // #71
const stored71 = (int(copy71) & 1023) + 1 // #71
fn value_71() int { return (int((i32_a * u32_a) * lit_a) & 1023) + 1 } // #71
fn from_copy_71() int { return (int(copy71) & 1023) + 1 } // #71
const copy72 = (i32_a * u32_a) / lit_a // #72
const size72 = (int((i32_a * u32_a) / lit_a) & 1023) + 1 // #72
const stored72 = (int(copy72) & 1023) + 1 // #72
fn value_72() int { return (int((i32_a * u32_a) / lit_a) & 1023) + 1 } // #72
fn from_copy_72() int { return (int(copy72) & 1023) + 1 } // #72
const copy73 = (i32_a * u32_a) % lit_a // #73
const size73 = (int((i32_a * u32_a) % lit_a) & 1023) + 1 // #73
const stored73 = (int(copy73) & 1023) + 1 // #73
fn value_73() int { return (int((i32_a * u32_a) % lit_a) & 1023) + 1 } // #73
fn from_copy_73() int { return (int(copy73) & 1023) + 1 } // #73
const copy74 = (i32_a * u32_a) | lit_a // #74
const size74 = (int((i32_a * u32_a) | lit_a) & 1023) + 1 // #74
const stored74 = (int(copy74) & 1023) + 1 // #74
fn value_74() int { return (int((i32_a * u32_a) | lit_a) & 1023) + 1 } // #74
fn from_copy_74() int { return (int(copy74) & 1023) + 1 } // #74
const copy75 = (i32_a & u32_a) + lit_a // #75
const size75 = (int((i32_a & u32_a) + lit_a) & 1023) + 1 // #75
const stored75 = (int(copy75) & 1023) + 1 // #75
fn value_75() int { return (int((i32_a & u32_a) + lit_a) & 1023) + 1 } // #75
fn from_copy_75() int { return (int(copy75) & 1023) + 1 } // #75
const copy76 = (i32_a & u32_a) * lit_a // #76
const size76 = (int((i32_a & u32_a) * lit_a) & 1023) + 1 // #76
const stored76 = (int(copy76) & 1023) + 1 // #76
fn value_76() int { return (int((i32_a & u32_a) * lit_a) & 1023) + 1 } // #76
fn from_copy_76() int { return (int(copy76) & 1023) + 1 } // #76
const copy77 = (i32_a & u32_a) / lit_a // #77
const size77 = (int((i32_a & u32_a) / lit_a) & 1023) + 1 // #77
const stored77 = (int(copy77) & 1023) + 1 // #77
fn value_77() int { return (int((i32_a & u32_a) / lit_a) & 1023) + 1 } // #77
fn from_copy_77() int { return (int(copy77) & 1023) + 1 } // #77
const copy78 = (i32_a & u32_a) % lit_a // #78
const size78 = (int((i32_a & u32_a) % lit_a) & 1023) + 1 // #78
const stored78 = (int(copy78) & 1023) + 1 // #78
fn value_78() int { return (int((i32_a & u32_a) % lit_a) & 1023) + 1 } // #78
fn from_copy_78() int { return (int(copy78) & 1023) + 1 } // #78
const copy79 = (i32_a & u32_a) | lit_a // #79
const size79 = (int((i32_a & u32_a) | lit_a) & 1023) + 1 // #79
const stored79 = (int(copy79) & 1023) + 1 // #79
fn value_79() int { return (int((i32_a & u32_a) | lit_a) & 1023) + 1 } // #79
fn from_copy_79() int { return (int(copy79) & 1023) + 1 } // #79
const copy80 = (i32_a | u32_a) + lit_a // #80
const size80 = (int((i32_a | u32_a) + lit_a) & 1023) + 1 // #80
const stored80 = (int(copy80) & 1023) + 1 // #80
fn value_80() int { return (int((i32_a | u32_a) + lit_a) & 1023) + 1 } // #80
fn from_copy_80() int { return (int(copy80) & 1023) + 1 } // #80
const copy81 = (i32_a | u32_a) * lit_a // #81
const size81 = (int((i32_a | u32_a) * lit_a) & 1023) + 1 // #81
const stored81 = (int(copy81) & 1023) + 1 // #81
fn value_81() int { return (int((i32_a | u32_a) * lit_a) & 1023) + 1 } // #81
fn from_copy_81() int { return (int(copy81) & 1023) + 1 } // #81
const copy82 = (i32_a | u32_a) / lit_a // #82
const size82 = (int((i32_a | u32_a) / lit_a) & 1023) + 1 // #82
const stored82 = (int(copy82) & 1023) + 1 // #82
fn value_82() int { return (int((i32_a | u32_a) / lit_a) & 1023) + 1 } // #82
fn from_copy_82() int { return (int(copy82) & 1023) + 1 } // #82
const copy83 = (i32_a | u32_a) % lit_a // #83
const size83 = (int((i32_a | u32_a) % lit_a) & 1023) + 1 // #83
const stored83 = (int(copy83) & 1023) + 1 // #83
fn value_83() int { return (int((i32_a | u32_a) % lit_a) & 1023) + 1 } // #83
fn from_copy_83() int { return (int(copy83) & 1023) + 1 } // #83
const copy84 = (i32_a | u32_a) | lit_a // #84
const size84 = (int((i32_a | u32_a) | lit_a) & 1023) + 1 // #84
const stored84 = (int(copy84) & 1023) + 1 // #84
fn value_84() int { return (int((i32_a | u32_a) | lit_a) & 1023) + 1 } // #84
fn from_copy_84() int { return (int(copy84) & 1023) + 1 } // #84
const copy85 = (i32_a ^ u32_a) + lit_a // #85
const size85 = (int((i32_a ^ u32_a) + lit_a) & 1023) + 1 // #85
const stored85 = (int(copy85) & 1023) + 1 // #85
fn value_85() int { return (int((i32_a ^ u32_a) + lit_a) & 1023) + 1 } // #85
fn from_copy_85() int { return (int(copy85) & 1023) + 1 } // #85
const copy86 = (i32_a ^ u32_a) * lit_a // #86
const size86 = (int((i32_a ^ u32_a) * lit_a) & 1023) + 1 // #86
const stored86 = (int(copy86) & 1023) + 1 // #86
fn value_86() int { return (int((i32_a ^ u32_a) * lit_a) & 1023) + 1 } // #86
fn from_copy_86() int { return (int(copy86) & 1023) + 1 } // #86
const copy87 = (i32_a ^ u32_a) / lit_a // #87
const size87 = (int((i32_a ^ u32_a) / lit_a) & 1023) + 1 // #87
const stored87 = (int(copy87) & 1023) + 1 // #87
fn value_87() int { return (int((i32_a ^ u32_a) / lit_a) & 1023) + 1 } // #87
fn from_copy_87() int { return (int(copy87) & 1023) + 1 } // #87
const copy88 = (i32_a ^ u32_a) % lit_a // #88
const size88 = (int((i32_a ^ u32_a) % lit_a) & 1023) + 1 // #88
const stored88 = (int(copy88) & 1023) + 1 // #88
fn value_88() int { return (int((i32_a ^ u32_a) % lit_a) & 1023) + 1 } // #88
fn from_copy_88() int { return (int(copy88) & 1023) + 1 } // #88
const copy89 = (i32_a ^ u32_a) | lit_a // #89
const size89 = (int((i32_a ^ u32_a) | lit_a) & 1023) + 1 // #89
const stored89 = (int(copy89) & 1023) + 1 // #89
fn value_89() int { return (int((i32_a ^ u32_a) | lit_a) & 1023) + 1 } // #89
fn from_copy_89() int { return (int(copy89) & 1023) + 1 } // #89
const copy90 = (sum_b + u32_b) + i64_a // #90
const size90 = (int((sum_b + u32_b) + i64_a) & 1023) + 1 // #90
const stored90 = (int(copy90) & 1023) + 1 // #90
fn value_90() int { return (int((sum_b + u32_b) + i64_a) & 1023) + 1 } // #90
fn from_copy_90() int { return (int(copy90) & 1023) + 1 } // #90
const copy91 = (sum_b + u32_b) * i64_a // #91
const size91 = (int((sum_b + u32_b) * i64_a) & 1023) + 1 // #91
const stored91 = (int(copy91) & 1023) + 1 // #91
fn value_91() int { return (int((sum_b + u32_b) * i64_a) & 1023) + 1 } // #91
fn from_copy_91() int { return (int(copy91) & 1023) + 1 } // #91
const copy92 = (sum_b + u32_b) / i64_a // #92
const size92 = (int((sum_b + u32_b) / i64_a) & 1023) + 1 // #92
const stored92 = (int(copy92) & 1023) + 1 // #92
fn value_92() int { return (int((sum_b + u32_b) / i64_a) & 1023) + 1 } // #92
fn from_copy_92() int { return (int(copy92) & 1023) + 1 } // #92
const copy93 = (sum_b + u32_b) % i64_a // #93
const size93 = (int((sum_b + u32_b) % i64_a) & 1023) + 1 // #93
const stored93 = (int(copy93) & 1023) + 1 // #93
fn value_93() int { return (int((sum_b + u32_b) % i64_a) & 1023) + 1 } // #93
fn from_copy_93() int { return (int(copy93) & 1023) + 1 } // #93
const copy94 = (sum_b + u32_b) | i64_a // #94
const size94 = (int((sum_b + u32_b) | i64_a) & 1023) + 1 // #94
const stored94 = (int(copy94) & 1023) + 1 // #94
fn value_94() int { return (int((sum_b + u32_b) | i64_a) & 1023) + 1 } // #94
fn from_copy_94() int { return (int(copy94) & 1023) + 1 } // #94
const copy95 = (sum_b - u32_b) + i64_a // #95
const size95 = (int((sum_b - u32_b) + i64_a) & 1023) + 1 // #95
const stored95 = (int(copy95) & 1023) + 1 // #95
fn value_95() int { return (int((sum_b - u32_b) + i64_a) & 1023) + 1 } // #95
fn from_copy_95() int { return (int(copy95) & 1023) + 1 } // #95
const copy96 = (sum_b - u32_b) * i64_a // #96
const size96 = (int((sum_b - u32_b) * i64_a) & 1023) + 1 // #96
const stored96 = (int(copy96) & 1023) + 1 // #96
fn value_96() int { return (int((sum_b - u32_b) * i64_a) & 1023) + 1 } // #96
fn from_copy_96() int { return (int(copy96) & 1023) + 1 } // #96
const copy97 = (sum_b - u32_b) / i64_a // #97
const size97 = (int((sum_b - u32_b) / i64_a) & 1023) + 1 // #97
const stored97 = (int(copy97) & 1023) + 1 // #97
fn value_97() int { return (int((sum_b - u32_b) / i64_a) & 1023) + 1 } // #97
fn from_copy_97() int { return (int(copy97) & 1023) + 1 } // #97
const copy98 = (sum_b - u32_b) % i64_a // #98
const size98 = (int((sum_b - u32_b) % i64_a) & 1023) + 1 // #98
const stored98 = (int(copy98) & 1023) + 1 // #98
fn value_98() int { return (int((sum_b - u32_b) % i64_a) & 1023) + 1 } // #98
fn from_copy_98() int { return (int(copy98) & 1023) + 1 } // #98
const copy99 = (sum_b - u32_b) | i64_a // #99
const size99 = (int((sum_b - u32_b) | i64_a) & 1023) + 1 // #99
const stored99 = (int(copy99) & 1023) + 1 // #99
fn value_99() int { return (int((sum_b - u32_b) | i64_a) & 1023) + 1 } // #99
fn from_copy_99() int { return (int(copy99) & 1023) + 1 } // #99
const copy100 = (sum_b * u32_b) + i64_a // #100
const size100 = (int((sum_b * u32_b) + i64_a) & 1023) + 1 // #100
const stored100 = (int(copy100) & 1023) + 1 // #100
fn value_100() int { return (int((sum_b * u32_b) + i64_a) & 1023) + 1 } // #100
fn from_copy_100() int { return (int(copy100) & 1023) + 1 } // #100
const copy101 = (sum_b * u32_b) * i64_a // #101
const size101 = (int((sum_b * u32_b) * i64_a) & 1023) + 1 // #101
const stored101 = (int(copy101) & 1023) + 1 // #101
fn value_101() int { return (int((sum_b * u32_b) * i64_a) & 1023) + 1 } // #101
fn from_copy_101() int { return (int(copy101) & 1023) + 1 } // #101
const copy102 = (sum_b * u32_b) / i64_a // #102
const size102 = (int((sum_b * u32_b) / i64_a) & 1023) + 1 // #102
const stored102 = (int(copy102) & 1023) + 1 // #102
fn value_102() int { return (int((sum_b * u32_b) / i64_a) & 1023) + 1 } // #102
fn from_copy_102() int { return (int(copy102) & 1023) + 1 } // #102
const copy103 = (sum_b * u32_b) % i64_a // #103
const size103 = (int((sum_b * u32_b) % i64_a) & 1023) + 1 // #103
const stored103 = (int(copy103) & 1023) + 1 // #103
fn value_103() int { return (int((sum_b * u32_b) % i64_a) & 1023) + 1 } // #103
fn from_copy_103() int { return (int(copy103) & 1023) + 1 } // #103
const copy104 = (sum_b * u32_b) | i64_a // #104
const size104 = (int((sum_b * u32_b) | i64_a) & 1023) + 1 // #104
const stored104 = (int(copy104) & 1023) + 1 // #104
fn value_104() int { return (int((sum_b * u32_b) | i64_a) & 1023) + 1 } // #104
fn from_copy_104() int { return (int(copy104) & 1023) + 1 } // #104
const copy105 = (sum_b & u32_b) + i64_a // #105
const size105 = (int((sum_b & u32_b) + i64_a) & 1023) + 1 // #105
const stored105 = (int(copy105) & 1023) + 1 // #105
fn value_105() int { return (int((sum_b & u32_b) + i64_a) & 1023) + 1 } // #105
fn from_copy_105() int { return (int(copy105) & 1023) + 1 } // #105
const copy106 = (sum_b & u32_b) * i64_a // #106
const size106 = (int((sum_b & u32_b) * i64_a) & 1023) + 1 // #106
const stored106 = (int(copy106) & 1023) + 1 // #106
fn value_106() int { return (int((sum_b & u32_b) * i64_a) & 1023) + 1 } // #106
fn from_copy_106() int { return (int(copy106) & 1023) + 1 } // #106
const copy107 = (sum_b & u32_b) / i64_a // #107
const size107 = (int((sum_b & u32_b) / i64_a) & 1023) + 1 // #107
const stored107 = (int(copy107) & 1023) + 1 // #107
fn value_107() int { return (int((sum_b & u32_b) / i64_a) & 1023) + 1 } // #107
fn from_copy_107() int { return (int(copy107) & 1023) + 1 } // #107
const copy108 = (sum_b & u32_b) % i64_a // #108
const size108 = (int((sum_b & u32_b) % i64_a) & 1023) + 1 // #108
const stored108 = (int(copy108) & 1023) + 1 // #108
fn value_108() int { return (int((sum_b & u32_b) % i64_a) & 1023) + 1 } // #108
fn from_copy_108() int { return (int(copy108) & 1023) + 1 } // #108
const copy109 = (sum_b & u32_b) | i64_a // #109
const size109 = (int((sum_b & u32_b) | i64_a) & 1023) + 1 // #109
const stored109 = (int(copy109) & 1023) + 1 // #109
fn value_109() int { return (int((sum_b & u32_b) | i64_a) & 1023) + 1 } // #109
fn from_copy_109() int { return (int(copy109) & 1023) + 1 } // #109
const copy110 = (sum_b | u32_b) + i64_a // #110
const size110 = (int((sum_b | u32_b) + i64_a) & 1023) + 1 // #110
const stored110 = (int(copy110) & 1023) + 1 // #110
fn value_110() int { return (int((sum_b | u32_b) + i64_a) & 1023) + 1 } // #110
fn from_copy_110() int { return (int(copy110) & 1023) + 1 } // #110
const copy111 = (sum_b | u32_b) * i64_a // #111
const size111 = (int((sum_b | u32_b) * i64_a) & 1023) + 1 // #111
const stored111 = (int(copy111) & 1023) + 1 // #111
fn value_111() int { return (int((sum_b | u32_b) * i64_a) & 1023) + 1 } // #111
fn from_copy_111() int { return (int(copy111) & 1023) + 1 } // #111
const copy112 = (sum_b | u32_b) / i64_a // #112
const size112 = (int((sum_b | u32_b) / i64_a) & 1023) + 1 // #112
const stored112 = (int(copy112) & 1023) + 1 // #112
fn value_112() int { return (int((sum_b | u32_b) / i64_a) & 1023) + 1 } // #112
fn from_copy_112() int { return (int(copy112) & 1023) + 1 } // #112
const copy113 = (sum_b | u32_b) % i64_a // #113
const size113 = (int((sum_b | u32_b) % i64_a) & 1023) + 1 // #113
const stored113 = (int(copy113) & 1023) + 1 // #113
fn value_113() int { return (int((sum_b | u32_b) % i64_a) & 1023) + 1 } // #113
fn from_copy_113() int { return (int(copy113) & 1023) + 1 } // #113
const copy114 = (sum_b | u32_b) | i64_a // #114
const size114 = (int((sum_b | u32_b) | i64_a) & 1023) + 1 // #114
const stored114 = (int(copy114) & 1023) + 1 // #114
fn value_114() int { return (int((sum_b | u32_b) | i64_a) & 1023) + 1 } // #114
fn from_copy_114() int { return (int(copy114) & 1023) + 1 } // #114
const copy115 = (sum_b ^ u32_b) + i64_a // #115
const size115 = (int((sum_b ^ u32_b) + i64_a) & 1023) + 1 // #115
const stored115 = (int(copy115) & 1023) + 1 // #115
fn value_115() int { return (int((sum_b ^ u32_b) + i64_a) & 1023) + 1 } // #115
fn from_copy_115() int { return (int(copy115) & 1023) + 1 } // #115
const copy116 = (sum_b ^ u32_b) * i64_a // #116
const size116 = (int((sum_b ^ u32_b) * i64_a) & 1023) + 1 // #116
const stored116 = (int(copy116) & 1023) + 1 // #116
fn value_116() int { return (int((sum_b ^ u32_b) * i64_a) & 1023) + 1 } // #116
fn from_copy_116() int { return (int(copy116) & 1023) + 1 } // #116
const copy117 = (sum_b ^ u32_b) / i64_a // #117
const size117 = (int((sum_b ^ u32_b) / i64_a) & 1023) + 1 // #117
const stored117 = (int(copy117) & 1023) + 1 // #117
fn value_117() int { return (int((sum_b ^ u32_b) / i64_a) & 1023) + 1 } // #117
fn from_copy_117() int { return (int(copy117) & 1023) + 1 } // #117
const copy118 = (sum_b ^ u32_b) % i64_a // #118
const size118 = (int((sum_b ^ u32_b) % i64_a) & 1023) + 1 // #118
const stored118 = (int(copy118) & 1023) + 1 // #118
fn value_118() int { return (int((sum_b ^ u32_b) % i64_a) & 1023) + 1 } // #118
fn from_copy_118() int { return (int(copy118) & 1023) + 1 } // #118
const copy119 = (sum_b ^ u32_b) | i64_a // #119
const size119 = (int((sum_b ^ u32_b) | i64_a) & 1023) + 1 // #119
const stored119 = (int(copy119) & 1023) + 1 // #119
fn value_119() int { return (int((sum_b ^ u32_b) | i64_a) & 1023) + 1 } // #119
fn from_copy_119() int { return (int(copy119) & 1023) + 1 } // #119
const copy120 = (u8_a + lit_a) + u32_a // #120
const size120 = (int((u8_a + lit_a) + u32_a) & 1023) + 1 // #120
const stored120 = (int(copy120) & 1023) + 1 // #120
fn value_120() int { return (int((u8_a + lit_a) + u32_a) & 1023) + 1 } // #120
fn from_copy_120() int { return (int(copy120) & 1023) + 1 } // #120
const copy121 = (u8_a + lit_a) * u32_a // #121
const size121 = (int((u8_a + lit_a) * u32_a) & 1023) + 1 // #121
const stored121 = (int(copy121) & 1023) + 1 // #121
fn value_121() int { return (int((u8_a + lit_a) * u32_a) & 1023) + 1 } // #121
fn from_copy_121() int { return (int(copy121) & 1023) + 1 } // #121
const copy122 = (u8_a + lit_a) / u32_a // #122
const size122 = (int((u8_a + lit_a) / u32_a) & 1023) + 1 // #122
const stored122 = (int(copy122) & 1023) + 1 // #122
fn value_122() int { return (int((u8_a + lit_a) / u32_a) & 1023) + 1 } // #122
fn from_copy_122() int { return (int(copy122) & 1023) + 1 } // #122
const copy123 = (u8_a + lit_a) % u32_a // #123
const size123 = (int((u8_a + lit_a) % u32_a) & 1023) + 1 // #123
const stored123 = (int(copy123) & 1023) + 1 // #123
fn value_123() int { return (int((u8_a + lit_a) % u32_a) & 1023) + 1 } // #123
fn from_copy_123() int { return (int(copy123) & 1023) + 1 } // #123
const copy124 = (u8_a + lit_a) | u32_a // #124
const size124 = (int((u8_a + lit_a) | u32_a) & 1023) + 1 // #124
const stored124 = (int(copy124) & 1023) + 1 // #124
fn value_124() int { return (int((u8_a + lit_a) | u32_a) & 1023) + 1 } // #124
fn from_copy_124() int { return (int(copy124) & 1023) + 1 } // #124
const copy125 = (u8_a - lit_a) + u32_a // #125
const size125 = (int((u8_a - lit_a) + u32_a) & 1023) + 1 // #125
const stored125 = (int(copy125) & 1023) + 1 // #125
fn value_125() int { return (int((u8_a - lit_a) + u32_a) & 1023) + 1 } // #125
fn from_copy_125() int { return (int(copy125) & 1023) + 1 } // #125
const copy126 = (u8_a - lit_a) * u32_a // #126
const size126 = (int((u8_a - lit_a) * u32_a) & 1023) + 1 // #126
const stored126 = (int(copy126) & 1023) + 1 // #126
fn value_126() int { return (int((u8_a - lit_a) * u32_a) & 1023) + 1 } // #126
fn from_copy_126() int { return (int(copy126) & 1023) + 1 } // #126
const copy127 = (u8_a - lit_a) / u32_a // #127
const size127 = (int((u8_a - lit_a) / u32_a) & 1023) + 1 // #127
const stored127 = (int(copy127) & 1023) + 1 // #127
fn value_127() int { return (int((u8_a - lit_a) / u32_a) & 1023) + 1 } // #127
fn from_copy_127() int { return (int(copy127) & 1023) + 1 } // #127
const copy128 = (u8_a - lit_a) % u32_a // #128
const size128 = (int((u8_a - lit_a) % u32_a) & 1023) + 1 // #128
const stored128 = (int(copy128) & 1023) + 1 // #128
fn value_128() int { return (int((u8_a - lit_a) % u32_a) & 1023) + 1 } // #128
fn from_copy_128() int { return (int(copy128) & 1023) + 1 } // #128
const copy129 = (u8_a - lit_a) | u32_a // #129
const size129 = (int((u8_a - lit_a) | u32_a) & 1023) + 1 // #129
const stored129 = (int(copy129) & 1023) + 1 // #129
fn value_129() int { return (int((u8_a - lit_a) | u32_a) & 1023) + 1 } // #129
fn from_copy_129() int { return (int(copy129) & 1023) + 1 } // #129
const copy130 = (u8_a * lit_a) + u32_a // #130
const size130 = (int((u8_a * lit_a) + u32_a) & 1023) + 1 // #130
const stored130 = (int(copy130) & 1023) + 1 // #130
fn value_130() int { return (int((u8_a * lit_a) + u32_a) & 1023) + 1 } // #130
fn from_copy_130() int { return (int(copy130) & 1023) + 1 } // #130
const copy131 = (u8_a * lit_a) * u32_a // #131
const size131 = (int((u8_a * lit_a) * u32_a) & 1023) + 1 // #131
const stored131 = (int(copy131) & 1023) + 1 // #131
fn value_131() int { return (int((u8_a * lit_a) * u32_a) & 1023) + 1 } // #131
fn from_copy_131() int { return (int(copy131) & 1023) + 1 } // #131
const copy132 = (u8_a * lit_a) / u32_a // #132
const size132 = (int((u8_a * lit_a) / u32_a) & 1023) + 1 // #132
const stored132 = (int(copy132) & 1023) + 1 // #132
fn value_132() int { return (int((u8_a * lit_a) / u32_a) & 1023) + 1 } // #132
fn from_copy_132() int { return (int(copy132) & 1023) + 1 } // #132
const copy133 = (u8_a * lit_a) % u32_a // #133
const size133 = (int((u8_a * lit_a) % u32_a) & 1023) + 1 // #133
const stored133 = (int(copy133) & 1023) + 1 // #133
fn value_133() int { return (int((u8_a * lit_a) % u32_a) & 1023) + 1 } // #133
fn from_copy_133() int { return (int(copy133) & 1023) + 1 } // #133
const copy134 = (u8_a * lit_a) | u32_a // #134
const size134 = (int((u8_a * lit_a) | u32_a) & 1023) + 1 // #134
const stored134 = (int(copy134) & 1023) + 1 // #134
fn value_134() int { return (int((u8_a * lit_a) | u32_a) & 1023) + 1 } // #134
fn from_copy_134() int { return (int(copy134) & 1023) + 1 } // #134
const copy135 = (u8_a & lit_a) + u32_a // #135
const size135 = (int((u8_a & lit_a) + u32_a) & 1023) + 1 // #135
const stored135 = (int(copy135) & 1023) + 1 // #135
fn value_135() int { return (int((u8_a & lit_a) + u32_a) & 1023) + 1 } // #135
fn from_copy_135() int { return (int(copy135) & 1023) + 1 } // #135
const copy136 = (u8_a & lit_a) * u32_a // #136
const size136 = (int((u8_a & lit_a) * u32_a) & 1023) + 1 // #136
const stored136 = (int(copy136) & 1023) + 1 // #136
fn value_136() int { return (int((u8_a & lit_a) * u32_a) & 1023) + 1 } // #136
fn from_copy_136() int { return (int(copy136) & 1023) + 1 } // #136
const copy137 = (u8_a & lit_a) / u32_a // #137
const size137 = (int((u8_a & lit_a) / u32_a) & 1023) + 1 // #137
const stored137 = (int(copy137) & 1023) + 1 // #137
fn value_137() int { return (int((u8_a & lit_a) / u32_a) & 1023) + 1 } // #137
fn from_copy_137() int { return (int(copy137) & 1023) + 1 } // #137
const copy138 = (u8_a & lit_a) % u32_a // #138
const size138 = (int((u8_a & lit_a) % u32_a) & 1023) + 1 // #138
const stored138 = (int(copy138) & 1023) + 1 // #138
fn value_138() int { return (int((u8_a & lit_a) % u32_a) & 1023) + 1 } // #138
fn from_copy_138() int { return (int(copy138) & 1023) + 1 } // #138
const copy139 = (u8_a & lit_a) | u32_a // #139
const size139 = (int((u8_a & lit_a) | u32_a) & 1023) + 1 // #139
const stored139 = (int(copy139) & 1023) + 1 // #139
fn value_139() int { return (int((u8_a & lit_a) | u32_a) & 1023) + 1 } // #139
fn from_copy_139() int { return (int(copy139) & 1023) + 1 } // #139
const copy140 = (u8_a | lit_a) + u32_a // #140
const size140 = (int((u8_a | lit_a) + u32_a) & 1023) + 1 // #140
const stored140 = (int(copy140) & 1023) + 1 // #140
fn value_140() int { return (int((u8_a | lit_a) + u32_a) & 1023) + 1 } // #140
fn from_copy_140() int { return (int(copy140) & 1023) + 1 } // #140
const copy141 = (u8_a | lit_a) * u32_a // #141
const size141 = (int((u8_a | lit_a) * u32_a) & 1023) + 1 // #141
const stored141 = (int(copy141) & 1023) + 1 // #141
fn value_141() int { return (int((u8_a | lit_a) * u32_a) & 1023) + 1 } // #141
fn from_copy_141() int { return (int(copy141) & 1023) + 1 } // #141
const copy142 = (u8_a | lit_a) / u32_a // #142
const size142 = (int((u8_a | lit_a) / u32_a) & 1023) + 1 // #142
const stored142 = (int(copy142) & 1023) + 1 // #142
fn value_142() int { return (int((u8_a | lit_a) / u32_a) & 1023) + 1 } // #142
fn from_copy_142() int { return (int(copy142) & 1023) + 1 } // #142
const copy143 = (u8_a | lit_a) % u32_a // #143
const size143 = (int((u8_a | lit_a) % u32_a) & 1023) + 1 // #143
const stored143 = (int(copy143) & 1023) + 1 // #143
fn value_143() int { return (int((u8_a | lit_a) % u32_a) & 1023) + 1 } // #143
fn from_copy_143() int { return (int(copy143) & 1023) + 1 } // #143
const copy144 = (u8_a | lit_a) | u32_a // #144
const size144 = (int((u8_a | lit_a) | u32_a) & 1023) + 1 // #144
const stored144 = (int(copy144) & 1023) + 1 // #144
fn value_144() int { return (int((u8_a | lit_a) | u32_a) & 1023) + 1 } // #144
fn from_copy_144() int { return (int(copy144) & 1023) + 1 } // #144
const copy145 = (u8_a ^ lit_a) + u32_a // #145
const size145 = (int((u8_a ^ lit_a) + u32_a) & 1023) + 1 // #145
const stored145 = (int(copy145) & 1023) + 1 // #145
fn value_145() int { return (int((u8_a ^ lit_a) + u32_a) & 1023) + 1 } // #145
fn from_copy_145() int { return (int(copy145) & 1023) + 1 } // #145
const copy146 = (u8_a ^ lit_a) * u32_a // #146
const size146 = (int((u8_a ^ lit_a) * u32_a) & 1023) + 1 // #146
const stored146 = (int(copy146) & 1023) + 1 // #146
fn value_146() int { return (int((u8_a ^ lit_a) * u32_a) & 1023) + 1 } // #146
fn from_copy_146() int { return (int(copy146) & 1023) + 1 } // #146
const copy147 = (u8_a ^ lit_a) / u32_a // #147
const size147 = (int((u8_a ^ lit_a) / u32_a) & 1023) + 1 // #147
const stored147 = (int(copy147) & 1023) + 1 // #147
fn value_147() int { return (int((u8_a ^ lit_a) / u32_a) & 1023) + 1 } // #147
fn from_copy_147() int { return (int(copy147) & 1023) + 1 } // #147
const copy148 = (u8_a ^ lit_a) % u32_a // #148
const size148 = (int((u8_a ^ lit_a) % u32_a) & 1023) + 1 // #148
const stored148 = (int(copy148) & 1023) + 1 // #148
fn value_148() int { return (int((u8_a ^ lit_a) % u32_a) & 1023) + 1 } // #148
fn from_copy_148() int { return (int(copy148) & 1023) + 1 } // #148
const copy149 = (u8_a ^ lit_a) | u32_a // #149
const size149 = (int((u8_a ^ lit_a) | u32_a) & 1023) + 1 // #149
const stored149 = (int(copy149) & 1023) + 1 // #149
fn value_149() int { return (int((u8_a ^ lit_a) | u32_a) & 1023) + 1 } // #149
fn from_copy_149() int { return (int(copy149) & 1023) + 1 } // #149
const copy150 = (i8_a + u8_a) + u8_b // #150
const size150 = (int((i8_a + u8_a) + u8_b) & 1023) + 1 // #150
const stored150 = (int(copy150) & 1023) + 1 // #150
fn value_150() int { return (int((i8_a + u8_a) + u8_b) & 1023) + 1 } // #150
fn from_copy_150() int { return (int(copy150) & 1023) + 1 } // #150
const copy151 = (i8_a + u8_a) * u8_b // #151
const size151 = (int((i8_a + u8_a) * u8_b) & 1023) + 1 // #151
const stored151 = (int(copy151) & 1023) + 1 // #151
fn value_151() int { return (int((i8_a + u8_a) * u8_b) & 1023) + 1 } // #151
fn from_copy_151() int { return (int(copy151) & 1023) + 1 } // #151
const copy152 = (i8_a + u8_a) / u8_b // #152
const size152 = (int((i8_a + u8_a) / u8_b) & 1023) + 1 // #152
const stored152 = (int(copy152) & 1023) + 1 // #152
fn value_152() int { return (int((i8_a + u8_a) / u8_b) & 1023) + 1 } // #152
fn from_copy_152() int { return (int(copy152) & 1023) + 1 } // #152
const copy153 = (i8_a + u8_a) % u8_b // #153
const size153 = (int((i8_a + u8_a) % u8_b) & 1023) + 1 // #153
const stored153 = (int(copy153) & 1023) + 1 // #153
fn value_153() int { return (int((i8_a + u8_a) % u8_b) & 1023) + 1 } // #153
fn from_copy_153() int { return (int(copy153) & 1023) + 1 } // #153
const copy154 = (i8_a + u8_a) | u8_b // #154
const size154 = (int((i8_a + u8_a) | u8_b) & 1023) + 1 // #154
const stored154 = (int(copy154) & 1023) + 1 // #154
fn value_154() int { return (int((i8_a + u8_a) | u8_b) & 1023) + 1 } // #154
fn from_copy_154() int { return (int(copy154) & 1023) + 1 } // #154
const copy155 = (i8_a - u8_a) + u8_b // #155
const size155 = (int((i8_a - u8_a) + u8_b) & 1023) + 1 // #155
const stored155 = (int(copy155) & 1023) + 1 // #155
fn value_155() int { return (int((i8_a - u8_a) + u8_b) & 1023) + 1 } // #155
fn from_copy_155() int { return (int(copy155) & 1023) + 1 } // #155
const copy156 = (i8_a - u8_a) * u8_b // #156
const size156 = (int((i8_a - u8_a) * u8_b) & 1023) + 1 // #156
const stored156 = (int(copy156) & 1023) + 1 // #156
fn value_156() int { return (int((i8_a - u8_a) * u8_b) & 1023) + 1 } // #156
fn from_copy_156() int { return (int(copy156) & 1023) + 1 } // #156
const copy157 = (i8_a - u8_a) / u8_b // #157
const size157 = (int((i8_a - u8_a) / u8_b) & 1023) + 1 // #157
const stored157 = (int(copy157) & 1023) + 1 // #157
fn value_157() int { return (int((i8_a - u8_a) / u8_b) & 1023) + 1 } // #157
fn from_copy_157() int { return (int(copy157) & 1023) + 1 } // #157
const copy158 = (i8_a - u8_a) % u8_b // #158
const size158 = (int((i8_a - u8_a) % u8_b) & 1023) + 1 // #158
const stored158 = (int(copy158) & 1023) + 1 // #158
fn value_158() int { return (int((i8_a - u8_a) % u8_b) & 1023) + 1 } // #158
fn from_copy_158() int { return (int(copy158) & 1023) + 1 } // #158
const copy159 = (i8_a - u8_a) | u8_b // #159
const size159 = (int((i8_a - u8_a) | u8_b) & 1023) + 1 // #159
const stored159 = (int(copy159) & 1023) + 1 // #159
fn value_159() int { return (int((i8_a - u8_a) | u8_b) & 1023) + 1 } // #159
fn from_copy_159() int { return (int(copy159) & 1023) + 1 } // #159
const copy160 = (i8_a * u8_a) + u8_b // #160
const size160 = (int((i8_a * u8_a) + u8_b) & 1023) + 1 // #160
const stored160 = (int(copy160) & 1023) + 1 // #160
fn value_160() int { return (int((i8_a * u8_a) + u8_b) & 1023) + 1 } // #160
fn from_copy_160() int { return (int(copy160) & 1023) + 1 } // #160
const copy161 = (i8_a * u8_a) * u8_b // #161
const size161 = (int((i8_a * u8_a) * u8_b) & 1023) + 1 // #161
const stored161 = (int(copy161) & 1023) + 1 // #161
fn value_161() int { return (int((i8_a * u8_a) * u8_b) & 1023) + 1 } // #161
fn from_copy_161() int { return (int(copy161) & 1023) + 1 } // #161
const copy162 = (i8_a * u8_a) / u8_b // #162
const size162 = (int((i8_a * u8_a) / u8_b) & 1023) + 1 // #162
const stored162 = (int(copy162) & 1023) + 1 // #162
fn value_162() int { return (int((i8_a * u8_a) / u8_b) & 1023) + 1 } // #162
fn from_copy_162() int { return (int(copy162) & 1023) + 1 } // #162
const copy163 = (i8_a * u8_a) % u8_b // #163
const size163 = (int((i8_a * u8_a) % u8_b) & 1023) + 1 // #163
const stored163 = (int(copy163) & 1023) + 1 // #163
fn value_163() int { return (int((i8_a * u8_a) % u8_b) & 1023) + 1 } // #163
fn from_copy_163() int { return (int(copy163) & 1023) + 1 } // #163
const copy164 = (i8_a * u8_a) | u8_b // #164
const size164 = (int((i8_a * u8_a) | u8_b) & 1023) + 1 // #164
const stored164 = (int(copy164) & 1023) + 1 // #164
fn value_164() int { return (int((i8_a * u8_a) | u8_b) & 1023) + 1 } // #164
fn from_copy_164() int { return (int(copy164) & 1023) + 1 } // #164
const copy165 = (i8_a & u8_a) + u8_b // #165
const size165 = (int((i8_a & u8_a) + u8_b) & 1023) + 1 // #165
const stored165 = (int(copy165) & 1023) + 1 // #165
fn value_165() int { return (int((i8_a & u8_a) + u8_b) & 1023) + 1 } // #165
fn from_copy_165() int { return (int(copy165) & 1023) + 1 } // #165
const copy166 = (i8_a & u8_a) * u8_b // #166
const size166 = (int((i8_a & u8_a) * u8_b) & 1023) + 1 // #166
const stored166 = (int(copy166) & 1023) + 1 // #166
fn value_166() int { return (int((i8_a & u8_a) * u8_b) & 1023) + 1 } // #166
fn from_copy_166() int { return (int(copy166) & 1023) + 1 } // #166
const copy167 = (i8_a & u8_a) / u8_b // #167
const size167 = (int((i8_a & u8_a) / u8_b) & 1023) + 1 // #167
const stored167 = (int(copy167) & 1023) + 1 // #167
fn value_167() int { return (int((i8_a & u8_a) / u8_b) & 1023) + 1 } // #167
fn from_copy_167() int { return (int(copy167) & 1023) + 1 } // #167
const copy168 = (i8_a & u8_a) % u8_b // #168
const size168 = (int((i8_a & u8_a) % u8_b) & 1023) + 1 // #168
const stored168 = (int(copy168) & 1023) + 1 // #168
fn value_168() int { return (int((i8_a & u8_a) % u8_b) & 1023) + 1 } // #168
fn from_copy_168() int { return (int(copy168) & 1023) + 1 } // #168
const copy169 = (i8_a & u8_a) | u8_b // #169
const size169 = (int((i8_a & u8_a) | u8_b) & 1023) + 1 // #169
const stored169 = (int(copy169) & 1023) + 1 // #169
fn value_169() int { return (int((i8_a & u8_a) | u8_b) & 1023) + 1 } // #169
fn from_copy_169() int { return (int(copy169) & 1023) + 1 } // #169
const copy170 = (i8_a | u8_a) + u8_b // #170
const size170 = (int((i8_a | u8_a) + u8_b) & 1023) + 1 // #170
const stored170 = (int(copy170) & 1023) + 1 // #170
fn value_170() int { return (int((i8_a | u8_a) + u8_b) & 1023) + 1 } // #170
fn from_copy_170() int { return (int(copy170) & 1023) + 1 } // #170
const copy171 = (i8_a | u8_a) * u8_b // #171
const size171 = (int((i8_a | u8_a) * u8_b) & 1023) + 1 // #171
const stored171 = (int(copy171) & 1023) + 1 // #171
fn value_171() int { return (int((i8_a | u8_a) * u8_b) & 1023) + 1 } // #171
fn from_copy_171() int { return (int(copy171) & 1023) + 1 } // #171
const copy172 = (i8_a | u8_a) / u8_b // #172
const size172 = (int((i8_a | u8_a) / u8_b) & 1023) + 1 // #172
const stored172 = (int(copy172) & 1023) + 1 // #172
fn value_172() int { return (int((i8_a | u8_a) / u8_b) & 1023) + 1 } // #172
fn from_copy_172() int { return (int(copy172) & 1023) + 1 } // #172
const copy173 = (i8_a | u8_a) % u8_b // #173
const size173 = (int((i8_a | u8_a) % u8_b) & 1023) + 1 // #173
const stored173 = (int(copy173) & 1023) + 1 // #173
fn value_173() int { return (int((i8_a | u8_a) % u8_b) & 1023) + 1 } // #173
fn from_copy_173() int { return (int(copy173) & 1023) + 1 } // #173
const copy174 = (i8_a | u8_a) | u8_b // #174
const size174 = (int((i8_a | u8_a) | u8_b) & 1023) + 1 // #174
const stored174 = (int(copy174) & 1023) + 1 // #174
fn value_174() int { return (int((i8_a | u8_a) | u8_b) & 1023) + 1 } // #174
fn from_copy_174() int { return (int(copy174) & 1023) + 1 } // #174
const copy175 = (i8_a ^ u8_a) + u8_b // #175
const size175 = (int((i8_a ^ u8_a) + u8_b) & 1023) + 1 // #175
const stored175 = (int(copy175) & 1023) + 1 // #175
fn value_175() int { return (int((i8_a ^ u8_a) + u8_b) & 1023) + 1 } // #175
fn from_copy_175() int { return (int(copy175) & 1023) + 1 } // #175
const copy176 = (i8_a ^ u8_a) * u8_b // #176
const size176 = (int((i8_a ^ u8_a) * u8_b) & 1023) + 1 // #176
const stored176 = (int(copy176) & 1023) + 1 // #176
fn value_176() int { return (int((i8_a ^ u8_a) * u8_b) & 1023) + 1 } // #176
fn from_copy_176() int { return (int(copy176) & 1023) + 1 } // #176
const copy177 = (i8_a ^ u8_a) / u8_b // #177
const size177 = (int((i8_a ^ u8_a) / u8_b) & 1023) + 1 // #177
const stored177 = (int(copy177) & 1023) + 1 // #177
fn value_177() int { return (int((i8_a ^ u8_a) / u8_b) & 1023) + 1 } // #177
fn from_copy_177() int { return (int(copy177) & 1023) + 1 } // #177
const copy178 = (i8_a ^ u8_a) % u8_b // #178
const size178 = (int((i8_a ^ u8_a) % u8_b) & 1023) + 1 // #178
const stored178 = (int(copy178) & 1023) + 1 // #178
fn value_178() int { return (int((i8_a ^ u8_a) % u8_b) & 1023) + 1 } // #178
fn from_copy_178() int { return (int(copy178) & 1023) + 1 } // #178
const copy179 = (i8_a ^ u8_a) | u8_b // #179
const size179 = (int((i8_a ^ u8_a) | u8_b) & 1023) + 1 // #179
const stored179 = (int(copy179) & 1023) + 1 // #179
fn value_179() int { return (int((i8_a ^ u8_a) | u8_b) & 1023) + 1 } // #179
fn from_copy_179() int { return (int(copy179) & 1023) + 1 } // #179
const copy180 = (i16_a + u16_a) + int_b // #180
const size180 = (int((i16_a + u16_a) + int_b) & 1023) + 1 // #180
const stored180 = (int(copy180) & 1023) + 1 // #180
fn value_180() int { return (int((i16_a + u16_a) + int_b) & 1023) + 1 } // #180
fn from_copy_180() int { return (int(copy180) & 1023) + 1 } // #180
const copy181 = (i16_a + u16_a) * int_b // #181
const size181 = (int((i16_a + u16_a) * int_b) & 1023) + 1 // #181
const stored181 = (int(copy181) & 1023) + 1 // #181
fn value_181() int { return (int((i16_a + u16_a) * int_b) & 1023) + 1 } // #181
fn from_copy_181() int { return (int(copy181) & 1023) + 1 } // #181
const copy182 = (i16_a + u16_a) / int_b // #182
const size182 = (int((i16_a + u16_a) / int_b) & 1023) + 1 // #182
const stored182 = (int(copy182) & 1023) + 1 // #182
fn value_182() int { return (int((i16_a + u16_a) / int_b) & 1023) + 1 } // #182
fn from_copy_182() int { return (int(copy182) & 1023) + 1 } // #182
const copy183 = (i16_a + u16_a) % int_b // #183
const size183 = (int((i16_a + u16_a) % int_b) & 1023) + 1 // #183
const stored183 = (int(copy183) & 1023) + 1 // #183
fn value_183() int { return (int((i16_a + u16_a) % int_b) & 1023) + 1 } // #183
fn from_copy_183() int { return (int(copy183) & 1023) + 1 } // #183
const copy184 = (i16_a + u16_a) | int_b // #184
const size184 = (int((i16_a + u16_a) | int_b) & 1023) + 1 // #184
const stored184 = (int(copy184) & 1023) + 1 // #184
fn value_184() int { return (int((i16_a + u16_a) | int_b) & 1023) + 1 } // #184
fn from_copy_184() int { return (int(copy184) & 1023) + 1 } // #184
const copy185 = (i16_a - u16_a) + int_b // #185
const size185 = (int((i16_a - u16_a) + int_b) & 1023) + 1 // #185
const stored185 = (int(copy185) & 1023) + 1 // #185
fn value_185() int { return (int((i16_a - u16_a) + int_b) & 1023) + 1 } // #185
fn from_copy_185() int { return (int(copy185) & 1023) + 1 } // #185
const copy186 = (i16_a - u16_a) * int_b // #186
const size186 = (int((i16_a - u16_a) * int_b) & 1023) + 1 // #186
const stored186 = (int(copy186) & 1023) + 1 // #186
fn value_186() int { return (int((i16_a - u16_a) * int_b) & 1023) + 1 } // #186
fn from_copy_186() int { return (int(copy186) & 1023) + 1 } // #186
const copy187 = (i16_a - u16_a) / int_b // #187
const size187 = (int((i16_a - u16_a) / int_b) & 1023) + 1 // #187
const stored187 = (int(copy187) & 1023) + 1 // #187
fn value_187() int { return (int((i16_a - u16_a) / int_b) & 1023) + 1 } // #187
fn from_copy_187() int { return (int(copy187) & 1023) + 1 } // #187
const copy188 = (i16_a - u16_a) % int_b // #188
const size188 = (int((i16_a - u16_a) % int_b) & 1023) + 1 // #188
const stored188 = (int(copy188) & 1023) + 1 // #188
fn value_188() int { return (int((i16_a - u16_a) % int_b) & 1023) + 1 } // #188
fn from_copy_188() int { return (int(copy188) & 1023) + 1 } // #188
const copy189 = (i16_a - u16_a) | int_b // #189
const size189 = (int((i16_a - u16_a) | int_b) & 1023) + 1 // #189
const stored189 = (int(copy189) & 1023) + 1 // #189
fn value_189() int { return (int((i16_a - u16_a) | int_b) & 1023) + 1 } // #189
fn from_copy_189() int { return (int(copy189) & 1023) + 1 } // #189
const copy190 = (i16_a * u16_a) + int_b // #190
const size190 = (int((i16_a * u16_a) + int_b) & 1023) + 1 // #190
const stored190 = (int(copy190) & 1023) + 1 // #190
fn value_190() int { return (int((i16_a * u16_a) + int_b) & 1023) + 1 } // #190
fn from_copy_190() int { return (int(copy190) & 1023) + 1 } // #190
const copy191 = (i16_a * u16_a) * int_b // #191
const size191 = (int((i16_a * u16_a) * int_b) & 1023) + 1 // #191
const stored191 = (int(copy191) & 1023) + 1 // #191
fn value_191() int { return (int((i16_a * u16_a) * int_b) & 1023) + 1 } // #191
fn from_copy_191() int { return (int(copy191) & 1023) + 1 } // #191
const copy192 = (i16_a * u16_a) / int_b // #192
const size192 = (int((i16_a * u16_a) / int_b) & 1023) + 1 // #192
const stored192 = (int(copy192) & 1023) + 1 // #192
fn value_192() int { return (int((i16_a * u16_a) / int_b) & 1023) + 1 } // #192
fn from_copy_192() int { return (int(copy192) & 1023) + 1 } // #192
const copy193 = (i16_a * u16_a) % int_b // #193
const size193 = (int((i16_a * u16_a) % int_b) & 1023) + 1 // #193
const stored193 = (int(copy193) & 1023) + 1 // #193
fn value_193() int { return (int((i16_a * u16_a) % int_b) & 1023) + 1 } // #193
fn from_copy_193() int { return (int(copy193) & 1023) + 1 } // #193
const copy194 = (i16_a * u16_a) | int_b // #194
const size194 = (int((i16_a * u16_a) | int_b) & 1023) + 1 // #194
const stored194 = (int(copy194) & 1023) + 1 // #194
fn value_194() int { return (int((i16_a * u16_a) | int_b) & 1023) + 1 } // #194
fn from_copy_194() int { return (int(copy194) & 1023) + 1 } // #194
const copy195 = (i16_a & u16_a) + int_b // #195
const size195 = (int((i16_a & u16_a) + int_b) & 1023) + 1 // #195
const stored195 = (int(copy195) & 1023) + 1 // #195
fn value_195() int { return (int((i16_a & u16_a) + int_b) & 1023) + 1 } // #195
fn from_copy_195() int { return (int(copy195) & 1023) + 1 } // #195
const copy196 = (i16_a & u16_a) * int_b // #196
const size196 = (int((i16_a & u16_a) * int_b) & 1023) + 1 // #196
const stored196 = (int(copy196) & 1023) + 1 // #196
fn value_196() int { return (int((i16_a & u16_a) * int_b) & 1023) + 1 } // #196
fn from_copy_196() int { return (int(copy196) & 1023) + 1 } // #196
const copy197 = (i16_a & u16_a) / int_b // #197
const size197 = (int((i16_a & u16_a) / int_b) & 1023) + 1 // #197
const stored197 = (int(copy197) & 1023) + 1 // #197
fn value_197() int { return (int((i16_a & u16_a) / int_b) & 1023) + 1 } // #197
fn from_copy_197() int { return (int(copy197) & 1023) + 1 } // #197
const copy198 = (i16_a & u16_a) % int_b // #198
const size198 = (int((i16_a & u16_a) % int_b) & 1023) + 1 // #198
const stored198 = (int(copy198) & 1023) + 1 // #198
fn value_198() int { return (int((i16_a & u16_a) % int_b) & 1023) + 1 } // #198
fn from_copy_198() int { return (int(copy198) & 1023) + 1 } // #198
const copy199 = (i16_a & u16_a) | int_b // #199
const size199 = (int((i16_a & u16_a) | int_b) & 1023) + 1 // #199
const stored199 = (int(copy199) & 1023) + 1 // #199
fn value_199() int { return (int((i16_a & u16_a) | int_b) & 1023) + 1 } // #199
fn from_copy_199() int { return (int(copy199) & 1023) + 1 } // #199
const copy200 = (i16_a | u16_a) + int_b // #200
const size200 = (int((i16_a | u16_a) + int_b) & 1023) + 1 // #200
const stored200 = (int(copy200) & 1023) + 1 // #200
fn value_200() int { return (int((i16_a | u16_a) + int_b) & 1023) + 1 } // #200
fn from_copy_200() int { return (int(copy200) & 1023) + 1 } // #200
const copy201 = (i16_a | u16_a) * int_b // #201
const size201 = (int((i16_a | u16_a) * int_b) & 1023) + 1 // #201
const stored201 = (int(copy201) & 1023) + 1 // #201
fn value_201() int { return (int((i16_a | u16_a) * int_b) & 1023) + 1 } // #201
fn from_copy_201() int { return (int(copy201) & 1023) + 1 } // #201
const copy202 = (i16_a | u16_a) / int_b // #202
const size202 = (int((i16_a | u16_a) / int_b) & 1023) + 1 // #202
const stored202 = (int(copy202) & 1023) + 1 // #202
fn value_202() int { return (int((i16_a | u16_a) / int_b) & 1023) + 1 } // #202
fn from_copy_202() int { return (int(copy202) & 1023) + 1 } // #202
const copy203 = (i16_a | u16_a) % int_b // #203
const size203 = (int((i16_a | u16_a) % int_b) & 1023) + 1 // #203
const stored203 = (int(copy203) & 1023) + 1 // #203
fn value_203() int { return (int((i16_a | u16_a) % int_b) & 1023) + 1 } // #203
fn from_copy_203() int { return (int(copy203) & 1023) + 1 } // #203
const copy204 = (i16_a | u16_a) | int_b // #204
const size204 = (int((i16_a | u16_a) | int_b) & 1023) + 1 // #204
const stored204 = (int(copy204) & 1023) + 1 // #204
fn value_204() int { return (int((i16_a | u16_a) | int_b) & 1023) + 1 } // #204
fn from_copy_204() int { return (int(copy204) & 1023) + 1 } // #204
const copy205 = (i16_a ^ u16_a) + int_b // #205
const size205 = (int((i16_a ^ u16_a) + int_b) & 1023) + 1 // #205
const stored205 = (int(copy205) & 1023) + 1 // #205
fn value_205() int { return (int((i16_a ^ u16_a) + int_b) & 1023) + 1 } // #205
fn from_copy_205() int { return (int(copy205) & 1023) + 1 } // #205
const copy206 = (i16_a ^ u16_a) * int_b // #206
const size206 = (int((i16_a ^ u16_a) * int_b) & 1023) + 1 // #206
const stored206 = (int(copy206) & 1023) + 1 // #206
fn value_206() int { return (int((i16_a ^ u16_a) * int_b) & 1023) + 1 } // #206
fn from_copy_206() int { return (int(copy206) & 1023) + 1 } // #206
const copy207 = (i16_a ^ u16_a) / int_b // #207
const size207 = (int((i16_a ^ u16_a) / int_b) & 1023) + 1 // #207
const stored207 = (int(copy207) & 1023) + 1 // #207
fn value_207() int { return (int((i16_a ^ u16_a) / int_b) & 1023) + 1 } // #207
fn from_copy_207() int { return (int(copy207) & 1023) + 1 } // #207
const copy208 = (i16_a ^ u16_a) % int_b // #208
const size208 = (int((i16_a ^ u16_a) % int_b) & 1023) + 1 // #208
const stored208 = (int(copy208) & 1023) + 1 // #208
fn value_208() int { return (int((i16_a ^ u16_a) % int_b) & 1023) + 1 } // #208
fn from_copy_208() int { return (int(copy208) & 1023) + 1 } // #208
const copy209 = (i16_a ^ u16_a) | int_b // #209
const size209 = (int((i16_a ^ u16_a) | int_b) & 1023) + 1 // #209
const stored209 = (int(copy209) & 1023) + 1 // #209
fn value_209() int { return (int((i16_a ^ u16_a) | int_b) & 1023) + 1 } // #209
fn from_copy_209() int { return (int(copy209) & 1023) + 1 } // #209
const copy210 = (u32_b + i64_b) + lit_b // #210
const size210 = (int((u32_b + i64_b) + lit_b) & 1023) + 1 // #210
const stored210 = (int(copy210) & 1023) + 1 // #210
fn value_210() int { return (int((u32_b + i64_b) + lit_b) & 1023) + 1 } // #210
fn from_copy_210() int { return (int(copy210) & 1023) + 1 } // #210
const copy211 = (u32_b + i64_b) * lit_b // #211
const size211 = (int((u32_b + i64_b) * lit_b) & 1023) + 1 // #211
const stored211 = (int(copy211) & 1023) + 1 // #211
fn value_211() int { return (int((u32_b + i64_b) * lit_b) & 1023) + 1 } // #211
fn from_copy_211() int { return (int(copy211) & 1023) + 1 } // #211
const copy212 = (u32_b + i64_b) / lit_b // #212
const size212 = (int((u32_b + i64_b) / lit_b) & 1023) + 1 // #212
const stored212 = (int(copy212) & 1023) + 1 // #212
fn value_212() int { return (int((u32_b + i64_b) / lit_b) & 1023) + 1 } // #212
fn from_copy_212() int { return (int(copy212) & 1023) + 1 } // #212
const copy213 = (u32_b + i64_b) % lit_b // #213
const size213 = (int((u32_b + i64_b) % lit_b) & 1023) + 1 // #213
const stored213 = (int(copy213) & 1023) + 1 // #213
fn value_213() int { return (int((u32_b + i64_b) % lit_b) & 1023) + 1 } // #213
fn from_copy_213() int { return (int(copy213) & 1023) + 1 } // #213
const copy214 = (u32_b + i64_b) | lit_b // #214
const size214 = (int((u32_b + i64_b) | lit_b) & 1023) + 1 // #214
const stored214 = (int(copy214) & 1023) + 1 // #214
fn value_214() int { return (int((u32_b + i64_b) | lit_b) & 1023) + 1 } // #214
fn from_copy_214() int { return (int(copy214) & 1023) + 1 } // #214
const copy215 = (u32_b - i64_b) + lit_b // #215
const size215 = (int((u32_b - i64_b) + lit_b) & 1023) + 1 // #215
const stored215 = (int(copy215) & 1023) + 1 // #215
fn value_215() int { return (int((u32_b - i64_b) + lit_b) & 1023) + 1 } // #215
fn from_copy_215() int { return (int(copy215) & 1023) + 1 } // #215
const copy216 = (u32_b - i64_b) * lit_b // #216
const size216 = (int((u32_b - i64_b) * lit_b) & 1023) + 1 // #216
const stored216 = (int(copy216) & 1023) + 1 // #216
fn value_216() int { return (int((u32_b - i64_b) * lit_b) & 1023) + 1 } // #216
fn from_copy_216() int { return (int(copy216) & 1023) + 1 } // #216
const copy217 = (u32_b - i64_b) / lit_b // #217
const size217 = (int((u32_b - i64_b) / lit_b) & 1023) + 1 // #217
const stored217 = (int(copy217) & 1023) + 1 // #217
fn value_217() int { return (int((u32_b - i64_b) / lit_b) & 1023) + 1 } // #217
fn from_copy_217() int { return (int(copy217) & 1023) + 1 } // #217
const copy218 = (u32_b - i64_b) % lit_b // #218
const size218 = (int((u32_b - i64_b) % lit_b) & 1023) + 1 // #218
const stored218 = (int(copy218) & 1023) + 1 // #218
fn value_218() int { return (int((u32_b - i64_b) % lit_b) & 1023) + 1 } // #218
fn from_copy_218() int { return (int(copy218) & 1023) + 1 } // #218
const copy219 = (u32_b - i64_b) | lit_b // #219
const size219 = (int((u32_b - i64_b) | lit_b) & 1023) + 1 // #219
const stored219 = (int(copy219) & 1023) + 1 // #219
fn value_219() int { return (int((u32_b - i64_b) | lit_b) & 1023) + 1 } // #219
fn from_copy_219() int { return (int(copy219) & 1023) + 1 } // #219
const copy220 = (u32_b * i64_b) + lit_b // #220
const size220 = (int((u32_b * i64_b) + lit_b) & 1023) + 1 // #220
const stored220 = (int(copy220) & 1023) + 1 // #220
fn value_220() int { return (int((u32_b * i64_b) + lit_b) & 1023) + 1 } // #220
fn from_copy_220() int { return (int(copy220) & 1023) + 1 } // #220
const copy221 = (u32_b * i64_b) * lit_b // #221
const size221 = (int((u32_b * i64_b) * lit_b) & 1023) + 1 // #221
const stored221 = (int(copy221) & 1023) + 1 // #221
fn value_221() int { return (int((u32_b * i64_b) * lit_b) & 1023) + 1 } // #221
fn from_copy_221() int { return (int(copy221) & 1023) + 1 } // #221
const copy222 = (u32_b * i64_b) / lit_b // #222
const size222 = (int((u32_b * i64_b) / lit_b) & 1023) + 1 // #222
const stored222 = (int(copy222) & 1023) + 1 // #222
fn value_222() int { return (int((u32_b * i64_b) / lit_b) & 1023) + 1 } // #222
fn from_copy_222() int { return (int(copy222) & 1023) + 1 } // #222
const copy223 = (u32_b * i64_b) % lit_b // #223
const size223 = (int((u32_b * i64_b) % lit_b) & 1023) + 1 // #223
const stored223 = (int(copy223) & 1023) + 1 // #223
fn value_223() int { return (int((u32_b * i64_b) % lit_b) & 1023) + 1 } // #223
fn from_copy_223() int { return (int(copy223) & 1023) + 1 } // #223
const copy224 = (u32_b * i64_b) | lit_b // #224
const size224 = (int((u32_b * i64_b) | lit_b) & 1023) + 1 // #224
const stored224 = (int(copy224) & 1023) + 1 // #224
fn value_224() int { return (int((u32_b * i64_b) | lit_b) & 1023) + 1 } // #224
fn from_copy_224() int { return (int(copy224) & 1023) + 1 } // #224
const copy225 = (u32_b & i64_b) + lit_b // #225
const size225 = (int((u32_b & i64_b) + lit_b) & 1023) + 1 // #225
const stored225 = (int(copy225) & 1023) + 1 // #225
fn value_225() int { return (int((u32_b & i64_b) + lit_b) & 1023) + 1 } // #225
fn from_copy_225() int { return (int(copy225) & 1023) + 1 } // #225
const copy226 = (u32_b & i64_b) * lit_b // #226
const size226 = (int((u32_b & i64_b) * lit_b) & 1023) + 1 // #226
const stored226 = (int(copy226) & 1023) + 1 // #226
fn value_226() int { return (int((u32_b & i64_b) * lit_b) & 1023) + 1 } // #226
fn from_copy_226() int { return (int(copy226) & 1023) + 1 } // #226
const copy227 = (u32_b & i64_b) / lit_b // #227
const size227 = (int((u32_b & i64_b) / lit_b) & 1023) + 1 // #227
const stored227 = (int(copy227) & 1023) + 1 // #227
fn value_227() int { return (int((u32_b & i64_b) / lit_b) & 1023) + 1 } // #227
fn from_copy_227() int { return (int(copy227) & 1023) + 1 } // #227
const copy228 = (u32_b & i64_b) % lit_b // #228
const size228 = (int((u32_b & i64_b) % lit_b) & 1023) + 1 // #228
const stored228 = (int(copy228) & 1023) + 1 // #228
fn value_228() int { return (int((u32_b & i64_b) % lit_b) & 1023) + 1 } // #228
fn from_copy_228() int { return (int(copy228) & 1023) + 1 } // #228
const copy229 = (u32_b & i64_b) | lit_b // #229
const size229 = (int((u32_b & i64_b) | lit_b) & 1023) + 1 // #229
const stored229 = (int(copy229) & 1023) + 1 // #229
fn value_229() int { return (int((u32_b & i64_b) | lit_b) & 1023) + 1 } // #229
fn from_copy_229() int { return (int(copy229) & 1023) + 1 } // #229
const copy230 = (u32_b | i64_b) + lit_b // #230
const size230 = (int((u32_b | i64_b) + lit_b) & 1023) + 1 // #230
const stored230 = (int(copy230) & 1023) + 1 // #230
fn value_230() int { return (int((u32_b | i64_b) + lit_b) & 1023) + 1 } // #230
fn from_copy_230() int { return (int(copy230) & 1023) + 1 } // #230
const copy231 = (u32_b | i64_b) * lit_b // #231
const size231 = (int((u32_b | i64_b) * lit_b) & 1023) + 1 // #231
const stored231 = (int(copy231) & 1023) + 1 // #231
fn value_231() int { return (int((u32_b | i64_b) * lit_b) & 1023) + 1 } // #231
fn from_copy_231() int { return (int(copy231) & 1023) + 1 } // #231
const copy232 = (u32_b | i64_b) / lit_b // #232
const size232 = (int((u32_b | i64_b) / lit_b) & 1023) + 1 // #232
const stored232 = (int(copy232) & 1023) + 1 // #232
fn value_232() int { return (int((u32_b | i64_b) / lit_b) & 1023) + 1 } // #232
fn from_copy_232() int { return (int(copy232) & 1023) + 1 } // #232
const copy233 = (u32_b | i64_b) % lit_b // #233
const size233 = (int((u32_b | i64_b) % lit_b) & 1023) + 1 // #233
const stored233 = (int(copy233) & 1023) + 1 // #233
fn value_233() int { return (int((u32_b | i64_b) % lit_b) & 1023) + 1 } // #233
fn from_copy_233() int { return (int(copy233) & 1023) + 1 } // #233
const copy234 = (u32_b | i64_b) | lit_b // #234
const size234 = (int((u32_b | i64_b) | lit_b) & 1023) + 1 // #234
const stored234 = (int(copy234) & 1023) + 1 // #234
fn value_234() int { return (int((u32_b | i64_b) | lit_b) & 1023) + 1 } // #234
fn from_copy_234() int { return (int(copy234) & 1023) + 1 } // #234
const copy235 = (u32_b ^ i64_b) + lit_b // #235
const size235 = (int((u32_b ^ i64_b) + lit_b) & 1023) + 1 // #235
const stored235 = (int(copy235) & 1023) + 1 // #235
fn value_235() int { return (int((u32_b ^ i64_b) + lit_b) & 1023) + 1 } // #235
fn from_copy_235() int { return (int(copy235) & 1023) + 1 } // #235
const copy236 = (u32_b ^ i64_b) * lit_b // #236
const size236 = (int((u32_b ^ i64_b) * lit_b) & 1023) + 1 // #236
const stored236 = (int(copy236) & 1023) + 1 // #236
fn value_236() int { return (int((u32_b ^ i64_b) * lit_b) & 1023) + 1 } // #236
fn from_copy_236() int { return (int(copy236) & 1023) + 1 } // #236
const copy237 = (u32_b ^ i64_b) / lit_b // #237
const size237 = (int((u32_b ^ i64_b) / lit_b) & 1023) + 1 // #237
const stored237 = (int(copy237) & 1023) + 1 // #237
fn value_237() int { return (int((u32_b ^ i64_b) / lit_b) & 1023) + 1 } // #237
fn from_copy_237() int { return (int(copy237) & 1023) + 1 } // #237
const copy238 = (u32_b ^ i64_b) % lit_b // #238
const size238 = (int((u32_b ^ i64_b) % lit_b) & 1023) + 1 // #238
const stored238 = (int(copy238) & 1023) + 1 // #238
fn value_238() int { return (int((u32_b ^ i64_b) % lit_b) & 1023) + 1 } // #238
fn from_copy_238() int { return (int(copy238) & 1023) + 1 } // #238
const copy239 = (u32_b ^ i64_b) | lit_b // #239
const size239 = (int((u32_b ^ i64_b) | lit_b) & 1023) + 1 // #239
const stored239 = (int(copy239) & 1023) + 1 // #239
fn value_239() int { return (int((u32_b ^ i64_b) | lit_b) & 1023) + 1 } // #239
fn from_copy_239() int { return (int(copy239) & 1023) + 1 } // #239

fn part0(mut c Counter) {
	c.check('(i8_b + u16_b) + i16_b', size0, [size0]u8{}.len, [(int((i8_b + u16_b) + i16_b) & 1023) + 1]u8{}.len, stored0, [stored0]u8{}.len) // #0
	c.compare('(i8_b + u16_b) + i16_b', size0, value_0()) // #0
	c.compare('stored (i8_b + u16_b) + i16_b', stored0, from_copy_0()) // #0
	c.check('(i8_b + u16_b) * i16_b', size1, [size1]u8{}.len, [(int((i8_b + u16_b) * i16_b) & 1023) + 1]u8{}.len, stored1, [stored1]u8{}.len) // #1
	c.compare('(i8_b + u16_b) * i16_b', size1, value_1()) // #1
	c.compare('stored (i8_b + u16_b) * i16_b', stored1, from_copy_1()) // #1
	c.check('(i8_b + u16_b) / i16_b', size2, [size2]u8{}.len, [(int((i8_b + u16_b) / i16_b) & 1023) + 1]u8{}.len, stored2, [stored2]u8{}.len) // #2
	c.check('(i8_b + u16_b) % i16_b', size3, [size3]u8{}.len, [(int((i8_b + u16_b) % i16_b) & 1023) + 1]u8{}.len, stored3, [stored3]u8{}.len) // #3
	c.check('(i8_b + u16_b) | i16_b', size4, [size4]u8{}.len, [(int((i8_b + u16_b) | i16_b) & 1023) + 1]u8{}.len, stored4, [stored4]u8{}.len) // #4
	c.compare('(i8_b + u16_b) | i16_b', size4, value_4()) // #4
	c.compare('stored (i8_b + u16_b) | i16_b', stored4, from_copy_4()) // #4
	c.check('(i8_b - u16_b) + i16_b', size5, [size5]u8{}.len, [(int((i8_b - u16_b) + i16_b) & 1023) + 1]u8{}.len, stored5, [stored5]u8{}.len) // #5
	c.compare('(i8_b - u16_b) + i16_b', size5, value_5()) // #5
	c.compare('stored (i8_b - u16_b) + i16_b', stored5, from_copy_5()) // #5
	c.check('(i8_b - u16_b) * i16_b', size6, [size6]u8{}.len, [(int((i8_b - u16_b) * i16_b) & 1023) + 1]u8{}.len, stored6, [stored6]u8{}.len) // #6
	c.compare('(i8_b - u16_b) * i16_b', size6, value_6()) // #6
	c.compare('stored (i8_b - u16_b) * i16_b', stored6, from_copy_6()) // #6
	c.check('(i8_b - u16_b) / i16_b', size7, [size7]u8{}.len, [(int((i8_b - u16_b) / i16_b) & 1023) + 1]u8{}.len, stored7, [stored7]u8{}.len) // #7
	c.check('(i8_b - u16_b) % i16_b', size8, [size8]u8{}.len, [(int((i8_b - u16_b) % i16_b) & 1023) + 1]u8{}.len, stored8, [stored8]u8{}.len) // #8
	c.check('(i8_b - u16_b) | i16_b', size9, [size9]u8{}.len, [(int((i8_b - u16_b) | i16_b) & 1023) + 1]u8{}.len, stored9, [stored9]u8{}.len) // #9
	c.compare('(i8_b - u16_b) | i16_b', size9, value_9()) // #9
	c.compare('stored (i8_b - u16_b) | i16_b', stored9, from_copy_9()) // #9
	c.check('(i8_b * u16_b) + i16_b', size10, [size10]u8{}.len, [(int((i8_b * u16_b) + i16_b) & 1023) + 1]u8{}.len, stored10, [stored10]u8{}.len) // #10
	c.compare('(i8_b * u16_b) + i16_b', size10, value_10()) // #10
	c.compare('stored (i8_b * u16_b) + i16_b', stored10, from_copy_10()) // #10
	c.check('(i8_b * u16_b) * i16_b', size11, [size11]u8{}.len, [(int((i8_b * u16_b) * i16_b) & 1023) + 1]u8{}.len, stored11, [stored11]u8{}.len) // #11
	c.compare('(i8_b * u16_b) * i16_b', size11, value_11()) // #11
	c.compare('stored (i8_b * u16_b) * i16_b', stored11, from_copy_11()) // #11
	c.check('(i8_b * u16_b) / i16_b', size12, [size12]u8{}.len, [(int((i8_b * u16_b) / i16_b) & 1023) + 1]u8{}.len, stored12, [stored12]u8{}.len) // #12
	c.check('(i8_b * u16_b) % i16_b', size13, [size13]u8{}.len, [(int((i8_b * u16_b) % i16_b) & 1023) + 1]u8{}.len, stored13, [stored13]u8{}.len) // #13
	c.check('(i8_b * u16_b) | i16_b', size14, [size14]u8{}.len, [(int((i8_b * u16_b) | i16_b) & 1023) + 1]u8{}.len, stored14, [stored14]u8{}.len) // #14
	c.compare('(i8_b * u16_b) | i16_b', size14, value_14()) // #14
	c.compare('stored (i8_b * u16_b) | i16_b', stored14, from_copy_14()) // #14
	c.check('(i8_b & u16_b) + i16_b', size15, [size15]u8{}.len, [(int((i8_b & u16_b) + i16_b) & 1023) + 1]u8{}.len, stored15, [stored15]u8{}.len) // #15
	c.compare('(i8_b & u16_b) + i16_b', size15, value_15()) // #15
	c.compare('stored (i8_b & u16_b) + i16_b', stored15, from_copy_15()) // #15
	c.check('(i8_b & u16_b) * i16_b', size16, [size16]u8{}.len, [(int((i8_b & u16_b) * i16_b) & 1023) + 1]u8{}.len, stored16, [stored16]u8{}.len) // #16
	c.compare('(i8_b & u16_b) * i16_b', size16, value_16()) // #16
	c.compare('stored (i8_b & u16_b) * i16_b', stored16, from_copy_16()) // #16
	c.check('(i8_b & u16_b) / i16_b', size17, [size17]u8{}.len, [(int((i8_b & u16_b) / i16_b) & 1023) + 1]u8{}.len, stored17, [stored17]u8{}.len) // #17
	c.check('(i8_b & u16_b) % i16_b', size18, [size18]u8{}.len, [(int((i8_b & u16_b) % i16_b) & 1023) + 1]u8{}.len, stored18, [stored18]u8{}.len) // #18
	c.check('(i8_b & u16_b) | i16_b', size19, [size19]u8{}.len, [(int((i8_b & u16_b) | i16_b) & 1023) + 1]u8{}.len, stored19, [stored19]u8{}.len) // #19
	c.compare('(i8_b & u16_b) | i16_b', size19, value_19()) // #19
	c.compare('stored (i8_b & u16_b) | i16_b', stored19, from_copy_19()) // #19
	c.check('(i8_b | u16_b) + i16_b', size20, [size20]u8{}.len, [(int((i8_b | u16_b) + i16_b) & 1023) + 1]u8{}.len, stored20, [stored20]u8{}.len) // #20
	c.compare('(i8_b | u16_b) + i16_b', size20, value_20()) // #20
	c.compare('stored (i8_b | u16_b) + i16_b', stored20, from_copy_20()) // #20
	c.check('(i8_b | u16_b) * i16_b', size21, [size21]u8{}.len, [(int((i8_b | u16_b) * i16_b) & 1023) + 1]u8{}.len, stored21, [stored21]u8{}.len) // #21
	c.compare('(i8_b | u16_b) * i16_b', size21, value_21()) // #21
	c.compare('stored (i8_b | u16_b) * i16_b', stored21, from_copy_21()) // #21
	c.check('(i8_b | u16_b) / i16_b', size22, [size22]u8{}.len, [(int((i8_b | u16_b) / i16_b) & 1023) + 1]u8{}.len, stored22, [stored22]u8{}.len) // #22
	c.check('(i8_b | u16_b) % i16_b', size23, [size23]u8{}.len, [(int((i8_b | u16_b) % i16_b) & 1023) + 1]u8{}.len, stored23, [stored23]u8{}.len) // #23
	c.check('(i8_b | u16_b) | i16_b', size24, [size24]u8{}.len, [(int((i8_b | u16_b) | i16_b) & 1023) + 1]u8{}.len, stored24, [stored24]u8{}.len) // #24
	c.compare('(i8_b | u16_b) | i16_b', size24, value_24()) // #24
	c.compare('stored (i8_b | u16_b) | i16_b', stored24, from_copy_24()) // #24
	c.check('(i8_b ^ u16_b) + i16_b', size25, [size25]u8{}.len, [(int((i8_b ^ u16_b) + i16_b) & 1023) + 1]u8{}.len, stored25, [stored25]u8{}.len) // #25
	c.compare('(i8_b ^ u16_b) + i16_b', size25, value_25()) // #25
	c.compare('stored (i8_b ^ u16_b) + i16_b', stored25, from_copy_25()) // #25
	c.check('(i8_b ^ u16_b) * i16_b', size26, [size26]u8{}.len, [(int((i8_b ^ u16_b) * i16_b) & 1023) + 1]u8{}.len, stored26, [stored26]u8{}.len) // #26
	c.compare('(i8_b ^ u16_b) * i16_b', size26, value_26()) // #26
	c.compare('stored (i8_b ^ u16_b) * i16_b', stored26, from_copy_26()) // #26
	c.check('(i8_b ^ u16_b) / i16_b', size27, [size27]u8{}.len, [(int((i8_b ^ u16_b) / i16_b) & 1023) + 1]u8{}.len, stored27, [stored27]u8{}.len) // #27
	c.check('(i8_b ^ u16_b) % i16_b', size28, [size28]u8{}.len, [(int((i8_b ^ u16_b) % i16_b) & 1023) + 1]u8{}.len, stored28, [stored28]u8{}.len) // #28
	c.check('(i8_b ^ u16_b) | i16_b', size29, [size29]u8{}.len, [(int((i8_b ^ u16_b) | i16_b) & 1023) + 1]u8{}.len, stored29, [stored29]u8{}.len) // #29
	c.compare('(i8_b ^ u16_b) | i16_b', size29, value_29()) // #29
	c.compare('stored (i8_b ^ u16_b) | i16_b', stored29, from_copy_29()) // #29
}

fn part1(mut c Counter) {
	c.check('(u16_b + i8_b) + i16_b', size30, [size30]u8{}.len, [(int((u16_b + i8_b) + i16_b) & 1023) + 1]u8{}.len, stored30, [stored30]u8{}.len) // #30
	c.compare('(u16_b + i8_b) + i16_b', size30, value_30()) // #30
	c.compare('stored (u16_b + i8_b) + i16_b', stored30, from_copy_30()) // #30
	c.check('(u16_b + i8_b) * i16_b', size31, [size31]u8{}.len, [(int((u16_b + i8_b) * i16_b) & 1023) + 1]u8{}.len, stored31, [stored31]u8{}.len) // #31
	c.compare('(u16_b + i8_b) * i16_b', size31, value_31()) // #31
	c.compare('stored (u16_b + i8_b) * i16_b', stored31, from_copy_31()) // #31
	c.check('(u16_b + i8_b) / i16_b', size32, [size32]u8{}.len, [(int((u16_b + i8_b) / i16_b) & 1023) + 1]u8{}.len, stored32, [stored32]u8{}.len) // #32
	c.check('(u16_b + i8_b) % i16_b', size33, [size33]u8{}.len, [(int((u16_b + i8_b) % i16_b) & 1023) + 1]u8{}.len, stored33, [stored33]u8{}.len) // #33
	c.check('(u16_b + i8_b) | i16_b', size34, [size34]u8{}.len, [(int((u16_b + i8_b) | i16_b) & 1023) + 1]u8{}.len, stored34, [stored34]u8{}.len) // #34
	c.compare('(u16_b + i8_b) | i16_b', size34, value_34()) // #34
	c.compare('stored (u16_b + i8_b) | i16_b', stored34, from_copy_34()) // #34
	c.check('(u16_b - i8_b) + i16_b', size35, [size35]u8{}.len, [(int((u16_b - i8_b) + i16_b) & 1023) + 1]u8{}.len, stored35, [stored35]u8{}.len) // #35
	c.compare('(u16_b - i8_b) + i16_b', size35, value_35()) // #35
	c.compare('stored (u16_b - i8_b) + i16_b', stored35, from_copy_35()) // #35
	c.check('(u16_b - i8_b) * i16_b', size36, [size36]u8{}.len, [(int((u16_b - i8_b) * i16_b) & 1023) + 1]u8{}.len, stored36, [stored36]u8{}.len) // #36
	c.compare('(u16_b - i8_b) * i16_b', size36, value_36()) // #36
	c.compare('stored (u16_b - i8_b) * i16_b', stored36, from_copy_36()) // #36
	c.check('(u16_b - i8_b) / i16_b', size37, [size37]u8{}.len, [(int((u16_b - i8_b) / i16_b) & 1023) + 1]u8{}.len, stored37, [stored37]u8{}.len) // #37
	c.check('(u16_b - i8_b) % i16_b', size38, [size38]u8{}.len, [(int((u16_b - i8_b) % i16_b) & 1023) + 1]u8{}.len, stored38, [stored38]u8{}.len) // #38
	c.check('(u16_b - i8_b) | i16_b', size39, [size39]u8{}.len, [(int((u16_b - i8_b) | i16_b) & 1023) + 1]u8{}.len, stored39, [stored39]u8{}.len) // #39
	c.compare('(u16_b - i8_b) | i16_b', size39, value_39()) // #39
	c.compare('stored (u16_b - i8_b) | i16_b', stored39, from_copy_39()) // #39
	c.check('(u16_b * i8_b) + i16_b', size40, [size40]u8{}.len, [(int((u16_b * i8_b) + i16_b) & 1023) + 1]u8{}.len, stored40, [stored40]u8{}.len) // #40
	c.compare('(u16_b * i8_b) + i16_b', size40, value_40()) // #40
	c.compare('stored (u16_b * i8_b) + i16_b', stored40, from_copy_40()) // #40
	c.check('(u16_b * i8_b) * i16_b', size41, [size41]u8{}.len, [(int((u16_b * i8_b) * i16_b) & 1023) + 1]u8{}.len, stored41, [stored41]u8{}.len) // #41
	c.compare('(u16_b * i8_b) * i16_b', size41, value_41()) // #41
	c.compare('stored (u16_b * i8_b) * i16_b', stored41, from_copy_41()) // #41
	c.check('(u16_b * i8_b) / i16_b', size42, [size42]u8{}.len, [(int((u16_b * i8_b) / i16_b) & 1023) + 1]u8{}.len, stored42, [stored42]u8{}.len) // #42
	c.check('(u16_b * i8_b) % i16_b', size43, [size43]u8{}.len, [(int((u16_b * i8_b) % i16_b) & 1023) + 1]u8{}.len, stored43, [stored43]u8{}.len) // #43
	c.check('(u16_b * i8_b) | i16_b', size44, [size44]u8{}.len, [(int((u16_b * i8_b) | i16_b) & 1023) + 1]u8{}.len, stored44, [stored44]u8{}.len) // #44
	c.compare('(u16_b * i8_b) | i16_b', size44, value_44()) // #44
	c.compare('stored (u16_b * i8_b) | i16_b', stored44, from_copy_44()) // #44
	c.check('(u16_b & i8_b) + i16_b', size45, [size45]u8{}.len, [(int((u16_b & i8_b) + i16_b) & 1023) + 1]u8{}.len, stored45, [stored45]u8{}.len) // #45
	c.compare('(u16_b & i8_b) + i16_b', size45, value_45()) // #45
	c.compare('stored (u16_b & i8_b) + i16_b', stored45, from_copy_45()) // #45
	c.check('(u16_b & i8_b) * i16_b', size46, [size46]u8{}.len, [(int((u16_b & i8_b) * i16_b) & 1023) + 1]u8{}.len, stored46, [stored46]u8{}.len) // #46
	c.compare('(u16_b & i8_b) * i16_b', size46, value_46()) // #46
	c.compare('stored (u16_b & i8_b) * i16_b', stored46, from_copy_46()) // #46
	c.check('(u16_b & i8_b) / i16_b', size47, [size47]u8{}.len, [(int((u16_b & i8_b) / i16_b) & 1023) + 1]u8{}.len, stored47, [stored47]u8{}.len) // #47
	c.check('(u16_b & i8_b) % i16_b', size48, [size48]u8{}.len, [(int((u16_b & i8_b) % i16_b) & 1023) + 1]u8{}.len, stored48, [stored48]u8{}.len) // #48
	c.check('(u16_b & i8_b) | i16_b', size49, [size49]u8{}.len, [(int((u16_b & i8_b) | i16_b) & 1023) + 1]u8{}.len, stored49, [stored49]u8{}.len) // #49
	c.compare('(u16_b & i8_b) | i16_b', size49, value_49()) // #49
	c.compare('stored (u16_b & i8_b) | i16_b', stored49, from_copy_49()) // #49
	c.check('(u16_b | i8_b) + i16_b', size50, [size50]u8{}.len, [(int((u16_b | i8_b) + i16_b) & 1023) + 1]u8{}.len, stored50, [stored50]u8{}.len) // #50
	c.compare('(u16_b | i8_b) + i16_b', size50, value_50()) // #50
	c.compare('stored (u16_b | i8_b) + i16_b', stored50, from_copy_50()) // #50
	c.check('(u16_b | i8_b) * i16_b', size51, [size51]u8{}.len, [(int((u16_b | i8_b) * i16_b) & 1023) + 1]u8{}.len, stored51, [stored51]u8{}.len) // #51
	c.compare('(u16_b | i8_b) * i16_b', size51, value_51()) // #51
	c.compare('stored (u16_b | i8_b) * i16_b', stored51, from_copy_51()) // #51
	c.check('(u16_b | i8_b) / i16_b', size52, [size52]u8{}.len, [(int((u16_b | i8_b) / i16_b) & 1023) + 1]u8{}.len, stored52, [stored52]u8{}.len) // #52
	c.check('(u16_b | i8_b) % i16_b', size53, [size53]u8{}.len, [(int((u16_b | i8_b) % i16_b) & 1023) + 1]u8{}.len, stored53, [stored53]u8{}.len) // #53
	c.check('(u16_b | i8_b) | i16_b', size54, [size54]u8{}.len, [(int((u16_b | i8_b) | i16_b) & 1023) + 1]u8{}.len, stored54, [stored54]u8{}.len) // #54
	c.compare('(u16_b | i8_b) | i16_b', size54, value_54()) // #54
	c.compare('stored (u16_b | i8_b) | i16_b', stored54, from_copy_54()) // #54
	c.check('(u16_b ^ i8_b) + i16_b', size55, [size55]u8{}.len, [(int((u16_b ^ i8_b) + i16_b) & 1023) + 1]u8{}.len, stored55, [stored55]u8{}.len) // #55
	c.compare('(u16_b ^ i8_b) + i16_b', size55, value_55()) // #55
	c.compare('stored (u16_b ^ i8_b) + i16_b', stored55, from_copy_55()) // #55
	c.check('(u16_b ^ i8_b) * i16_b', size56, [size56]u8{}.len, [(int((u16_b ^ i8_b) * i16_b) & 1023) + 1]u8{}.len, stored56, [stored56]u8{}.len) // #56
	c.compare('(u16_b ^ i8_b) * i16_b', size56, value_56()) // #56
	c.compare('stored (u16_b ^ i8_b) * i16_b', stored56, from_copy_56()) // #56
	c.check('(u16_b ^ i8_b) / i16_b', size57, [size57]u8{}.len, [(int((u16_b ^ i8_b) / i16_b) & 1023) + 1]u8{}.len, stored57, [stored57]u8{}.len) // #57
	c.check('(u16_b ^ i8_b) % i16_b', size58, [size58]u8{}.len, [(int((u16_b ^ i8_b) % i16_b) & 1023) + 1]u8{}.len, stored58, [stored58]u8{}.len) // #58
	c.check('(u16_b ^ i8_b) | i16_b', size59, [size59]u8{}.len, [(int((u16_b ^ i8_b) | i16_b) & 1023) + 1]u8{}.len, stored59, [stored59]u8{}.len) // #59
	c.compare('(u16_b ^ i8_b) | i16_b', size59, value_59()) // #59
	c.compare('stored (u16_b ^ i8_b) | i16_b', stored59, from_copy_59()) // #59
}

fn part2(mut c Counter) {
	c.check('(i32_a + u32_a) + lit_a', size60, [size60]u8{}.len, [(int((i32_a + u32_a) + lit_a) & 1023) + 1]u8{}.len, stored60, [stored60]u8{}.len) // #60
	c.compare('(i32_a + u32_a) + lit_a', size60, value_60()) // #60
	c.compare('stored (i32_a + u32_a) + lit_a', stored60, from_copy_60()) // #60
	c.check('(i32_a + u32_a) * lit_a', size61, [size61]u8{}.len, [(int((i32_a + u32_a) * lit_a) & 1023) + 1]u8{}.len, stored61, [stored61]u8{}.len) // #61
	c.compare('(i32_a + u32_a) * lit_a', size61, value_61()) // #61
	c.compare('stored (i32_a + u32_a) * lit_a', stored61, from_copy_61()) // #61
	c.check('(i32_a + u32_a) / lit_a', size62, [size62]u8{}.len, [(int((i32_a + u32_a) / lit_a) & 1023) + 1]u8{}.len, stored62, [stored62]u8{}.len) // #62
	c.check('(i32_a + u32_a) % lit_a', size63, [size63]u8{}.len, [(int((i32_a + u32_a) % lit_a) & 1023) + 1]u8{}.len, stored63, [stored63]u8{}.len) // #63
	c.check('(i32_a + u32_a) | lit_a', size64, [size64]u8{}.len, [(int((i32_a + u32_a) | lit_a) & 1023) + 1]u8{}.len, stored64, [stored64]u8{}.len) // #64
	c.compare('(i32_a + u32_a) | lit_a', size64, value_64()) // #64
	c.compare('stored (i32_a + u32_a) | lit_a', stored64, from_copy_64()) // #64
	c.check('(i32_a - u32_a) + lit_a', size65, [size65]u8{}.len, [(int((i32_a - u32_a) + lit_a) & 1023) + 1]u8{}.len, stored65, [stored65]u8{}.len) // #65
	c.compare('(i32_a - u32_a) + lit_a', size65, value_65()) // #65
	c.compare('stored (i32_a - u32_a) + lit_a', stored65, from_copy_65()) // #65
	c.check('(i32_a - u32_a) * lit_a', size66, [size66]u8{}.len, [(int((i32_a - u32_a) * lit_a) & 1023) + 1]u8{}.len, stored66, [stored66]u8{}.len) // #66
	c.compare('(i32_a - u32_a) * lit_a', size66, value_66()) // #66
	c.compare('stored (i32_a - u32_a) * lit_a', stored66, from_copy_66()) // #66
	c.check('(i32_a - u32_a) / lit_a', size67, [size67]u8{}.len, [(int((i32_a - u32_a) / lit_a) & 1023) + 1]u8{}.len, stored67, [stored67]u8{}.len) // #67
	c.check('(i32_a - u32_a) % lit_a', size68, [size68]u8{}.len, [(int((i32_a - u32_a) % lit_a) & 1023) + 1]u8{}.len, stored68, [stored68]u8{}.len) // #68
	c.check('(i32_a - u32_a) | lit_a', size69, [size69]u8{}.len, [(int((i32_a - u32_a) | lit_a) & 1023) + 1]u8{}.len, stored69, [stored69]u8{}.len) // #69
	c.compare('(i32_a - u32_a) | lit_a', size69, value_69()) // #69
	c.compare('stored (i32_a - u32_a) | lit_a', stored69, from_copy_69()) // #69
	c.check('(i32_a * u32_a) + lit_a', size70, [size70]u8{}.len, [(int((i32_a * u32_a) + lit_a) & 1023) + 1]u8{}.len, stored70, [stored70]u8{}.len) // #70
	c.compare('(i32_a * u32_a) + lit_a', size70, value_70()) // #70
	c.compare('stored (i32_a * u32_a) + lit_a', stored70, from_copy_70()) // #70
	c.check('(i32_a * u32_a) * lit_a', size71, [size71]u8{}.len, [(int((i32_a * u32_a) * lit_a) & 1023) + 1]u8{}.len, stored71, [stored71]u8{}.len) // #71
	c.compare('(i32_a * u32_a) * lit_a', size71, value_71()) // #71
	c.compare('stored (i32_a * u32_a) * lit_a', stored71, from_copy_71()) // #71
	c.check('(i32_a * u32_a) / lit_a', size72, [size72]u8{}.len, [(int((i32_a * u32_a) / lit_a) & 1023) + 1]u8{}.len, stored72, [stored72]u8{}.len) // #72
	c.check('(i32_a * u32_a) % lit_a', size73, [size73]u8{}.len, [(int((i32_a * u32_a) % lit_a) & 1023) + 1]u8{}.len, stored73, [stored73]u8{}.len) // #73
	c.check('(i32_a * u32_a) | lit_a', size74, [size74]u8{}.len, [(int((i32_a * u32_a) | lit_a) & 1023) + 1]u8{}.len, stored74, [stored74]u8{}.len) // #74
	c.compare('(i32_a * u32_a) | lit_a', size74, value_74()) // #74
	c.compare('stored (i32_a * u32_a) | lit_a', stored74, from_copy_74()) // #74
	c.check('(i32_a & u32_a) + lit_a', size75, [size75]u8{}.len, [(int((i32_a & u32_a) + lit_a) & 1023) + 1]u8{}.len, stored75, [stored75]u8{}.len) // #75
	c.compare('(i32_a & u32_a) + lit_a', size75, value_75()) // #75
	c.compare('stored (i32_a & u32_a) + lit_a', stored75, from_copy_75()) // #75
	c.check('(i32_a & u32_a) * lit_a', size76, [size76]u8{}.len, [(int((i32_a & u32_a) * lit_a) & 1023) + 1]u8{}.len, stored76, [stored76]u8{}.len) // #76
	c.compare('(i32_a & u32_a) * lit_a', size76, value_76()) // #76
	c.compare('stored (i32_a & u32_a) * lit_a', stored76, from_copy_76()) // #76
	c.check('(i32_a & u32_a) / lit_a', size77, [size77]u8{}.len, [(int((i32_a & u32_a) / lit_a) & 1023) + 1]u8{}.len, stored77, [stored77]u8{}.len) // #77
	c.check('(i32_a & u32_a) % lit_a', size78, [size78]u8{}.len, [(int((i32_a & u32_a) % lit_a) & 1023) + 1]u8{}.len, stored78, [stored78]u8{}.len) // #78
	c.check('(i32_a & u32_a) | lit_a', size79, [size79]u8{}.len, [(int((i32_a & u32_a) | lit_a) & 1023) + 1]u8{}.len, stored79, [stored79]u8{}.len) // #79
	c.compare('(i32_a & u32_a) | lit_a', size79, value_79()) // #79
	c.compare('stored (i32_a & u32_a) | lit_a', stored79, from_copy_79()) // #79
	c.check('(i32_a | u32_a) + lit_a', size80, [size80]u8{}.len, [(int((i32_a | u32_a) + lit_a) & 1023) + 1]u8{}.len, stored80, [stored80]u8{}.len) // #80
	c.compare('(i32_a | u32_a) + lit_a', size80, value_80()) // #80
	c.compare('stored (i32_a | u32_a) + lit_a', stored80, from_copy_80()) // #80
	c.check('(i32_a | u32_a) * lit_a', size81, [size81]u8{}.len, [(int((i32_a | u32_a) * lit_a) & 1023) + 1]u8{}.len, stored81, [stored81]u8{}.len) // #81
	c.compare('(i32_a | u32_a) * lit_a', size81, value_81()) // #81
	c.compare('stored (i32_a | u32_a) * lit_a', stored81, from_copy_81()) // #81
	c.check('(i32_a | u32_a) / lit_a', size82, [size82]u8{}.len, [(int((i32_a | u32_a) / lit_a) & 1023) + 1]u8{}.len, stored82, [stored82]u8{}.len) // #82
	c.check('(i32_a | u32_a) % lit_a', size83, [size83]u8{}.len, [(int((i32_a | u32_a) % lit_a) & 1023) + 1]u8{}.len, stored83, [stored83]u8{}.len) // #83
	c.check('(i32_a | u32_a) | lit_a', size84, [size84]u8{}.len, [(int((i32_a | u32_a) | lit_a) & 1023) + 1]u8{}.len, stored84, [stored84]u8{}.len) // #84
	c.compare('(i32_a | u32_a) | lit_a', size84, value_84()) // #84
	c.compare('stored (i32_a | u32_a) | lit_a', stored84, from_copy_84()) // #84
	c.check('(i32_a ^ u32_a) + lit_a', size85, [size85]u8{}.len, [(int((i32_a ^ u32_a) + lit_a) & 1023) + 1]u8{}.len, stored85, [stored85]u8{}.len) // #85
	c.compare('(i32_a ^ u32_a) + lit_a', size85, value_85()) // #85
	c.compare('stored (i32_a ^ u32_a) + lit_a', stored85, from_copy_85()) // #85
	c.check('(i32_a ^ u32_a) * lit_a', size86, [size86]u8{}.len, [(int((i32_a ^ u32_a) * lit_a) & 1023) + 1]u8{}.len, stored86, [stored86]u8{}.len) // #86
	c.compare('(i32_a ^ u32_a) * lit_a', size86, value_86()) // #86
	c.compare('stored (i32_a ^ u32_a) * lit_a', stored86, from_copy_86()) // #86
	c.check('(i32_a ^ u32_a) / lit_a', size87, [size87]u8{}.len, [(int((i32_a ^ u32_a) / lit_a) & 1023) + 1]u8{}.len, stored87, [stored87]u8{}.len) // #87
	c.check('(i32_a ^ u32_a) % lit_a', size88, [size88]u8{}.len, [(int((i32_a ^ u32_a) % lit_a) & 1023) + 1]u8{}.len, stored88, [stored88]u8{}.len) // #88
	c.check('(i32_a ^ u32_a) | lit_a', size89, [size89]u8{}.len, [(int((i32_a ^ u32_a) | lit_a) & 1023) + 1]u8{}.len, stored89, [stored89]u8{}.len) // #89
	c.compare('(i32_a ^ u32_a) | lit_a', size89, value_89()) // #89
	c.compare('stored (i32_a ^ u32_a) | lit_a', stored89, from_copy_89()) // #89
}

fn part3(mut c Counter) {
	c.check('(sum_b + u32_b) + i64_a', size90, [size90]u8{}.len, [(int((sum_b + u32_b) + i64_a) & 1023) + 1]u8{}.len, stored90, [stored90]u8{}.len) // #90
	c.compare('(sum_b + u32_b) + i64_a', size90, value_90()) // #90
	c.compare('stored (sum_b + u32_b) + i64_a', stored90, from_copy_90()) // #90
	c.check('(sum_b + u32_b) * i64_a', size91, [size91]u8{}.len, [(int((sum_b + u32_b) * i64_a) & 1023) + 1]u8{}.len, stored91, [stored91]u8{}.len) // #91
	c.compare('(sum_b + u32_b) * i64_a', size91, value_91()) // #91
	c.compare('stored (sum_b + u32_b) * i64_a', stored91, from_copy_91()) // #91
	c.check('(sum_b + u32_b) / i64_a', size92, [size92]u8{}.len, [(int((sum_b + u32_b) / i64_a) & 1023) + 1]u8{}.len, stored92, [stored92]u8{}.len) // #92
	c.check('(sum_b + u32_b) % i64_a', size93, [size93]u8{}.len, [(int((sum_b + u32_b) % i64_a) & 1023) + 1]u8{}.len, stored93, [stored93]u8{}.len) // #93
	c.check('(sum_b + u32_b) | i64_a', size94, [size94]u8{}.len, [(int((sum_b + u32_b) | i64_a) & 1023) + 1]u8{}.len, stored94, [stored94]u8{}.len) // #94
	c.compare('(sum_b + u32_b) | i64_a', size94, value_94()) // #94
	c.compare('stored (sum_b + u32_b) | i64_a', stored94, from_copy_94()) // #94
	c.check('(sum_b - u32_b) + i64_a', size95, [size95]u8{}.len, [(int((sum_b - u32_b) + i64_a) & 1023) + 1]u8{}.len, stored95, [stored95]u8{}.len) // #95
	c.compare('(sum_b - u32_b) + i64_a', size95, value_95()) // #95
	c.compare('stored (sum_b - u32_b) + i64_a', stored95, from_copy_95()) // #95
	c.check('(sum_b - u32_b) * i64_a', size96, [size96]u8{}.len, [(int((sum_b - u32_b) * i64_a) & 1023) + 1]u8{}.len, stored96, [stored96]u8{}.len) // #96
	c.compare('(sum_b - u32_b) * i64_a', size96, value_96()) // #96
	c.compare('stored (sum_b - u32_b) * i64_a', stored96, from_copy_96()) // #96
	c.check('(sum_b - u32_b) / i64_a', size97, [size97]u8{}.len, [(int((sum_b - u32_b) / i64_a) & 1023) + 1]u8{}.len, stored97, [stored97]u8{}.len) // #97
	c.check('(sum_b - u32_b) % i64_a', size98, [size98]u8{}.len, [(int((sum_b - u32_b) % i64_a) & 1023) + 1]u8{}.len, stored98, [stored98]u8{}.len) // #98
	c.check('(sum_b - u32_b) | i64_a', size99, [size99]u8{}.len, [(int((sum_b - u32_b) | i64_a) & 1023) + 1]u8{}.len, stored99, [stored99]u8{}.len) // #99
	c.compare('(sum_b - u32_b) | i64_a', size99, value_99()) // #99
	c.compare('stored (sum_b - u32_b) | i64_a', stored99, from_copy_99()) // #99
	c.check('(sum_b * u32_b) + i64_a', size100, [size100]u8{}.len, [(int((sum_b * u32_b) + i64_a) & 1023) + 1]u8{}.len, stored100, [stored100]u8{}.len) // #100
	c.compare('(sum_b * u32_b) + i64_a', size100, value_100()) // #100
	c.compare('stored (sum_b * u32_b) + i64_a', stored100, from_copy_100()) // #100
	c.check('(sum_b * u32_b) * i64_a', size101, [size101]u8{}.len, [(int((sum_b * u32_b) * i64_a) & 1023) + 1]u8{}.len, stored101, [stored101]u8{}.len) // #101
	c.compare('(sum_b * u32_b) * i64_a', size101, value_101()) // #101
	c.compare('stored (sum_b * u32_b) * i64_a', stored101, from_copy_101()) // #101
	c.check('(sum_b * u32_b) / i64_a', size102, [size102]u8{}.len, [(int((sum_b * u32_b) / i64_a) & 1023) + 1]u8{}.len, stored102, [stored102]u8{}.len) // #102
	c.check('(sum_b * u32_b) % i64_a', size103, [size103]u8{}.len, [(int((sum_b * u32_b) % i64_a) & 1023) + 1]u8{}.len, stored103, [stored103]u8{}.len) // #103
	c.check('(sum_b * u32_b) | i64_a', size104, [size104]u8{}.len, [(int((sum_b * u32_b) | i64_a) & 1023) + 1]u8{}.len, stored104, [stored104]u8{}.len) // #104
	c.compare('(sum_b * u32_b) | i64_a', size104, value_104()) // #104
	c.compare('stored (sum_b * u32_b) | i64_a', stored104, from_copy_104()) // #104
	c.check('(sum_b & u32_b) + i64_a', size105, [size105]u8{}.len, [(int((sum_b & u32_b) + i64_a) & 1023) + 1]u8{}.len, stored105, [stored105]u8{}.len) // #105
	c.compare('(sum_b & u32_b) + i64_a', size105, value_105()) // #105
	c.compare('stored (sum_b & u32_b) + i64_a', stored105, from_copy_105()) // #105
	c.check('(sum_b & u32_b) * i64_a', size106, [size106]u8{}.len, [(int((sum_b & u32_b) * i64_a) & 1023) + 1]u8{}.len, stored106, [stored106]u8{}.len) // #106
	c.compare('(sum_b & u32_b) * i64_a', size106, value_106()) // #106
	c.compare('stored (sum_b & u32_b) * i64_a', stored106, from_copy_106()) // #106
	c.check('(sum_b & u32_b) / i64_a', size107, [size107]u8{}.len, [(int((sum_b & u32_b) / i64_a) & 1023) + 1]u8{}.len, stored107, [stored107]u8{}.len) // #107
	c.check('(sum_b & u32_b) % i64_a', size108, [size108]u8{}.len, [(int((sum_b & u32_b) % i64_a) & 1023) + 1]u8{}.len, stored108, [stored108]u8{}.len) // #108
	c.check('(sum_b & u32_b) | i64_a', size109, [size109]u8{}.len, [(int((sum_b & u32_b) | i64_a) & 1023) + 1]u8{}.len, stored109, [stored109]u8{}.len) // #109
	c.compare('(sum_b & u32_b) | i64_a', size109, value_109()) // #109
	c.compare('stored (sum_b & u32_b) | i64_a', stored109, from_copy_109()) // #109
	c.check('(sum_b | u32_b) + i64_a', size110, [size110]u8{}.len, [(int((sum_b | u32_b) + i64_a) & 1023) + 1]u8{}.len, stored110, [stored110]u8{}.len) // #110
	c.compare('(sum_b | u32_b) + i64_a', size110, value_110()) // #110
	c.compare('stored (sum_b | u32_b) + i64_a', stored110, from_copy_110()) // #110
	c.check('(sum_b | u32_b) * i64_a', size111, [size111]u8{}.len, [(int((sum_b | u32_b) * i64_a) & 1023) + 1]u8{}.len, stored111, [stored111]u8{}.len) // #111
	c.compare('(sum_b | u32_b) * i64_a', size111, value_111()) // #111
	c.compare('stored (sum_b | u32_b) * i64_a', stored111, from_copy_111()) // #111
	c.check('(sum_b | u32_b) / i64_a', size112, [size112]u8{}.len, [(int((sum_b | u32_b) / i64_a) & 1023) + 1]u8{}.len, stored112, [stored112]u8{}.len) // #112
	c.check('(sum_b | u32_b) % i64_a', size113, [size113]u8{}.len, [(int((sum_b | u32_b) % i64_a) & 1023) + 1]u8{}.len, stored113, [stored113]u8{}.len) // #113
	c.check('(sum_b | u32_b) | i64_a', size114, [size114]u8{}.len, [(int((sum_b | u32_b) | i64_a) & 1023) + 1]u8{}.len, stored114, [stored114]u8{}.len) // #114
	c.compare('(sum_b | u32_b) | i64_a', size114, value_114()) // #114
	c.compare('stored (sum_b | u32_b) | i64_a', stored114, from_copy_114()) // #114
	c.check('(sum_b ^ u32_b) + i64_a', size115, [size115]u8{}.len, [(int((sum_b ^ u32_b) + i64_a) & 1023) + 1]u8{}.len, stored115, [stored115]u8{}.len) // #115
	c.compare('(sum_b ^ u32_b) + i64_a', size115, value_115()) // #115
	c.compare('stored (sum_b ^ u32_b) + i64_a', stored115, from_copy_115()) // #115
	c.check('(sum_b ^ u32_b) * i64_a', size116, [size116]u8{}.len, [(int((sum_b ^ u32_b) * i64_a) & 1023) + 1]u8{}.len, stored116, [stored116]u8{}.len) // #116
	c.compare('(sum_b ^ u32_b) * i64_a', size116, value_116()) // #116
	c.compare('stored (sum_b ^ u32_b) * i64_a', stored116, from_copy_116()) // #116
	c.check('(sum_b ^ u32_b) / i64_a', size117, [size117]u8{}.len, [(int((sum_b ^ u32_b) / i64_a) & 1023) + 1]u8{}.len, stored117, [stored117]u8{}.len) // #117
	c.check('(sum_b ^ u32_b) % i64_a', size118, [size118]u8{}.len, [(int((sum_b ^ u32_b) % i64_a) & 1023) + 1]u8{}.len, stored118, [stored118]u8{}.len) // #118
	c.check('(sum_b ^ u32_b) | i64_a', size119, [size119]u8{}.len, [(int((sum_b ^ u32_b) | i64_a) & 1023) + 1]u8{}.len, stored119, [stored119]u8{}.len) // #119
	c.compare('(sum_b ^ u32_b) | i64_a', size119, value_119()) // #119
	c.compare('stored (sum_b ^ u32_b) | i64_a', stored119, from_copy_119()) // #119
}

fn part4(mut c Counter) {
	c.check('(u8_a + lit_a) + u32_a', size120, [size120]u8{}.len, [(int((u8_a + lit_a) + u32_a) & 1023) + 1]u8{}.len, stored120, [stored120]u8{}.len) // #120
	c.compare('(u8_a + lit_a) + u32_a', size120, value_120()) // #120
	c.compare('stored (u8_a + lit_a) + u32_a', stored120, from_copy_120()) // #120
	c.check('(u8_a + lit_a) * u32_a', size121, [size121]u8{}.len, [(int((u8_a + lit_a) * u32_a) & 1023) + 1]u8{}.len, stored121, [stored121]u8{}.len) // #121
	c.compare('(u8_a + lit_a) * u32_a', size121, value_121()) // #121
	c.compare('stored (u8_a + lit_a) * u32_a', stored121, from_copy_121()) // #121
	c.check('(u8_a + lit_a) / u32_a', size122, [size122]u8{}.len, [(int((u8_a + lit_a) / u32_a) & 1023) + 1]u8{}.len, stored122, [stored122]u8{}.len) // #122
	c.check('(u8_a + lit_a) % u32_a', size123, [size123]u8{}.len, [(int((u8_a + lit_a) % u32_a) & 1023) + 1]u8{}.len, stored123, [stored123]u8{}.len) // #123
	c.check('(u8_a + lit_a) | u32_a', size124, [size124]u8{}.len, [(int((u8_a + lit_a) | u32_a) & 1023) + 1]u8{}.len, stored124, [stored124]u8{}.len) // #124
	c.compare('(u8_a + lit_a) | u32_a', size124, value_124()) // #124
	c.compare('stored (u8_a + lit_a) | u32_a', stored124, from_copy_124()) // #124
	c.check('(u8_a - lit_a) + u32_a', size125, [size125]u8{}.len, [(int((u8_a - lit_a) + u32_a) & 1023) + 1]u8{}.len, stored125, [stored125]u8{}.len) // #125
	c.compare('(u8_a - lit_a) + u32_a', size125, value_125()) // #125
	c.compare('stored (u8_a - lit_a) + u32_a', stored125, from_copy_125()) // #125
	c.check('(u8_a - lit_a) * u32_a', size126, [size126]u8{}.len, [(int((u8_a - lit_a) * u32_a) & 1023) + 1]u8{}.len, stored126, [stored126]u8{}.len) // #126
	c.compare('(u8_a - lit_a) * u32_a', size126, value_126()) // #126
	c.compare('stored (u8_a - lit_a) * u32_a', stored126, from_copy_126()) // #126
	c.check('(u8_a - lit_a) / u32_a', size127, [size127]u8{}.len, [(int((u8_a - lit_a) / u32_a) & 1023) + 1]u8{}.len, stored127, [stored127]u8{}.len) // #127
	c.check('(u8_a - lit_a) % u32_a', size128, [size128]u8{}.len, [(int((u8_a - lit_a) % u32_a) & 1023) + 1]u8{}.len, stored128, [stored128]u8{}.len) // #128
	c.check('(u8_a - lit_a) | u32_a', size129, [size129]u8{}.len, [(int((u8_a - lit_a) | u32_a) & 1023) + 1]u8{}.len, stored129, [stored129]u8{}.len) // #129
	c.compare('(u8_a - lit_a) | u32_a', size129, value_129()) // #129
	c.compare('stored (u8_a - lit_a) | u32_a', stored129, from_copy_129()) // #129
	c.check('(u8_a * lit_a) + u32_a', size130, [size130]u8{}.len, [(int((u8_a * lit_a) + u32_a) & 1023) + 1]u8{}.len, stored130, [stored130]u8{}.len) // #130
	c.compare('(u8_a * lit_a) + u32_a', size130, value_130()) // #130
	c.compare('stored (u8_a * lit_a) + u32_a', stored130, from_copy_130()) // #130
	c.check('(u8_a * lit_a) * u32_a', size131, [size131]u8{}.len, [(int((u8_a * lit_a) * u32_a) & 1023) + 1]u8{}.len, stored131, [stored131]u8{}.len) // #131
	c.compare('(u8_a * lit_a) * u32_a', size131, value_131()) // #131
	c.compare('stored (u8_a * lit_a) * u32_a', stored131, from_copy_131()) // #131
	c.check('(u8_a * lit_a) / u32_a', size132, [size132]u8{}.len, [(int((u8_a * lit_a) / u32_a) & 1023) + 1]u8{}.len, stored132, [stored132]u8{}.len) // #132
	c.check('(u8_a * lit_a) % u32_a', size133, [size133]u8{}.len, [(int((u8_a * lit_a) % u32_a) & 1023) + 1]u8{}.len, stored133, [stored133]u8{}.len) // #133
	c.check('(u8_a * lit_a) | u32_a', size134, [size134]u8{}.len, [(int((u8_a * lit_a) | u32_a) & 1023) + 1]u8{}.len, stored134, [stored134]u8{}.len) // #134
	c.compare('(u8_a * lit_a) | u32_a', size134, value_134()) // #134
	c.compare('stored (u8_a * lit_a) | u32_a', stored134, from_copy_134()) // #134
	c.check('(u8_a & lit_a) + u32_a', size135, [size135]u8{}.len, [(int((u8_a & lit_a) + u32_a) & 1023) + 1]u8{}.len, stored135, [stored135]u8{}.len) // #135
	c.compare('(u8_a & lit_a) + u32_a', size135, value_135()) // #135
	c.compare('stored (u8_a & lit_a) + u32_a', stored135, from_copy_135()) // #135
	c.check('(u8_a & lit_a) * u32_a', size136, [size136]u8{}.len, [(int((u8_a & lit_a) * u32_a) & 1023) + 1]u8{}.len, stored136, [stored136]u8{}.len) // #136
	c.compare('(u8_a & lit_a) * u32_a', size136, value_136()) // #136
	c.compare('stored (u8_a & lit_a) * u32_a', stored136, from_copy_136()) // #136
	c.check('(u8_a & lit_a) / u32_a', size137, [size137]u8{}.len, [(int((u8_a & lit_a) / u32_a) & 1023) + 1]u8{}.len, stored137, [stored137]u8{}.len) // #137
	c.check('(u8_a & lit_a) % u32_a', size138, [size138]u8{}.len, [(int((u8_a & lit_a) % u32_a) & 1023) + 1]u8{}.len, stored138, [stored138]u8{}.len) // #138
	c.check('(u8_a & lit_a) | u32_a', size139, [size139]u8{}.len, [(int((u8_a & lit_a) | u32_a) & 1023) + 1]u8{}.len, stored139, [stored139]u8{}.len) // #139
	c.compare('(u8_a & lit_a) | u32_a', size139, value_139()) // #139
	c.compare('stored (u8_a & lit_a) | u32_a', stored139, from_copy_139()) // #139
	c.check('(u8_a | lit_a) + u32_a', size140, [size140]u8{}.len, [(int((u8_a | lit_a) + u32_a) & 1023) + 1]u8{}.len, stored140, [stored140]u8{}.len) // #140
	c.compare('(u8_a | lit_a) + u32_a', size140, value_140()) // #140
	c.compare('stored (u8_a | lit_a) + u32_a', stored140, from_copy_140()) // #140
	c.check('(u8_a | lit_a) * u32_a', size141, [size141]u8{}.len, [(int((u8_a | lit_a) * u32_a) & 1023) + 1]u8{}.len, stored141, [stored141]u8{}.len) // #141
	c.compare('(u8_a | lit_a) * u32_a', size141, value_141()) // #141
	c.compare('stored (u8_a | lit_a) * u32_a', stored141, from_copy_141()) // #141
	c.check('(u8_a | lit_a) / u32_a', size142, [size142]u8{}.len, [(int((u8_a | lit_a) / u32_a) & 1023) + 1]u8{}.len, stored142, [stored142]u8{}.len) // #142
	c.check('(u8_a | lit_a) % u32_a', size143, [size143]u8{}.len, [(int((u8_a | lit_a) % u32_a) & 1023) + 1]u8{}.len, stored143, [stored143]u8{}.len) // #143
	c.check('(u8_a | lit_a) | u32_a', size144, [size144]u8{}.len, [(int((u8_a | lit_a) | u32_a) & 1023) + 1]u8{}.len, stored144, [stored144]u8{}.len) // #144
	c.compare('(u8_a | lit_a) | u32_a', size144, value_144()) // #144
	c.compare('stored (u8_a | lit_a) | u32_a', stored144, from_copy_144()) // #144
	c.check('(u8_a ^ lit_a) + u32_a', size145, [size145]u8{}.len, [(int((u8_a ^ lit_a) + u32_a) & 1023) + 1]u8{}.len, stored145, [stored145]u8{}.len) // #145
	c.compare('(u8_a ^ lit_a) + u32_a', size145, value_145()) // #145
	c.compare('stored (u8_a ^ lit_a) + u32_a', stored145, from_copy_145()) // #145
	c.check('(u8_a ^ lit_a) * u32_a', size146, [size146]u8{}.len, [(int((u8_a ^ lit_a) * u32_a) & 1023) + 1]u8{}.len, stored146, [stored146]u8{}.len) // #146
	c.compare('(u8_a ^ lit_a) * u32_a', size146, value_146()) // #146
	c.compare('stored (u8_a ^ lit_a) * u32_a', stored146, from_copy_146()) // #146
	c.check('(u8_a ^ lit_a) / u32_a', size147, [size147]u8{}.len, [(int((u8_a ^ lit_a) / u32_a) & 1023) + 1]u8{}.len, stored147, [stored147]u8{}.len) // #147
	c.check('(u8_a ^ lit_a) % u32_a', size148, [size148]u8{}.len, [(int((u8_a ^ lit_a) % u32_a) & 1023) + 1]u8{}.len, stored148, [stored148]u8{}.len) // #148
	c.check('(u8_a ^ lit_a) | u32_a', size149, [size149]u8{}.len, [(int((u8_a ^ lit_a) | u32_a) & 1023) + 1]u8{}.len, stored149, [stored149]u8{}.len) // #149
	c.compare('(u8_a ^ lit_a) | u32_a', size149, value_149()) // #149
	c.compare('stored (u8_a ^ lit_a) | u32_a', stored149, from_copy_149()) // #149
}

fn part5(mut c Counter) {
	c.check('(i8_a + u8_a) + u8_b', size150, [size150]u8{}.len, [(int((i8_a + u8_a) + u8_b) & 1023) + 1]u8{}.len, stored150, [stored150]u8{}.len) // #150
	c.compare('(i8_a + u8_a) + u8_b', size150, value_150()) // #150
	c.compare('stored (i8_a + u8_a) + u8_b', stored150, from_copy_150()) // #150
	c.check('(i8_a + u8_a) * u8_b', size151, [size151]u8{}.len, [(int((i8_a + u8_a) * u8_b) & 1023) + 1]u8{}.len, stored151, [stored151]u8{}.len) // #151
	c.compare('(i8_a + u8_a) * u8_b', size151, value_151()) // #151
	c.compare('stored (i8_a + u8_a) * u8_b', stored151, from_copy_151()) // #151
	c.check('(i8_a + u8_a) / u8_b', size152, [size152]u8{}.len, [(int((i8_a + u8_a) / u8_b) & 1023) + 1]u8{}.len, stored152, [stored152]u8{}.len) // #152
	c.check('(i8_a + u8_a) % u8_b', size153, [size153]u8{}.len, [(int((i8_a + u8_a) % u8_b) & 1023) + 1]u8{}.len, stored153, [stored153]u8{}.len) // #153
	c.check('(i8_a + u8_a) | u8_b', size154, [size154]u8{}.len, [(int((i8_a + u8_a) | u8_b) & 1023) + 1]u8{}.len, stored154, [stored154]u8{}.len) // #154
	c.compare('(i8_a + u8_a) | u8_b', size154, value_154()) // #154
	c.compare('stored (i8_a + u8_a) | u8_b', stored154, from_copy_154()) // #154
	c.check('(i8_a - u8_a) + u8_b', size155, [size155]u8{}.len, [(int((i8_a - u8_a) + u8_b) & 1023) + 1]u8{}.len, stored155, [stored155]u8{}.len) // #155
	c.compare('(i8_a - u8_a) + u8_b', size155, value_155()) // #155
	c.compare('stored (i8_a - u8_a) + u8_b', stored155, from_copy_155()) // #155
	c.check('(i8_a - u8_a) * u8_b', size156, [size156]u8{}.len, [(int((i8_a - u8_a) * u8_b) & 1023) + 1]u8{}.len, stored156, [stored156]u8{}.len) // #156
	c.compare('(i8_a - u8_a) * u8_b', size156, value_156()) // #156
	c.compare('stored (i8_a - u8_a) * u8_b', stored156, from_copy_156()) // #156
	c.check('(i8_a - u8_a) / u8_b', size157, [size157]u8{}.len, [(int((i8_a - u8_a) / u8_b) & 1023) + 1]u8{}.len, stored157, [stored157]u8{}.len) // #157
	c.check('(i8_a - u8_a) % u8_b', size158, [size158]u8{}.len, [(int((i8_a - u8_a) % u8_b) & 1023) + 1]u8{}.len, stored158, [stored158]u8{}.len) // #158
	c.check('(i8_a - u8_a) | u8_b', size159, [size159]u8{}.len, [(int((i8_a - u8_a) | u8_b) & 1023) + 1]u8{}.len, stored159, [stored159]u8{}.len) // #159
	c.compare('(i8_a - u8_a) | u8_b', size159, value_159()) // #159
	c.compare('stored (i8_a - u8_a) | u8_b', stored159, from_copy_159()) // #159
	c.check('(i8_a * u8_a) + u8_b', size160, [size160]u8{}.len, [(int((i8_a * u8_a) + u8_b) & 1023) + 1]u8{}.len, stored160, [stored160]u8{}.len) // #160
	c.compare('(i8_a * u8_a) + u8_b', size160, value_160()) // #160
	c.compare('stored (i8_a * u8_a) + u8_b', stored160, from_copy_160()) // #160
	c.check('(i8_a * u8_a) * u8_b', size161, [size161]u8{}.len, [(int((i8_a * u8_a) * u8_b) & 1023) + 1]u8{}.len, stored161, [stored161]u8{}.len) // #161
	c.compare('(i8_a * u8_a) * u8_b', size161, value_161()) // #161
	c.compare('stored (i8_a * u8_a) * u8_b', stored161, from_copy_161()) // #161
	c.check('(i8_a * u8_a) / u8_b', size162, [size162]u8{}.len, [(int((i8_a * u8_a) / u8_b) & 1023) + 1]u8{}.len, stored162, [stored162]u8{}.len) // #162
	c.check('(i8_a * u8_a) % u8_b', size163, [size163]u8{}.len, [(int((i8_a * u8_a) % u8_b) & 1023) + 1]u8{}.len, stored163, [stored163]u8{}.len) // #163
	c.check('(i8_a * u8_a) | u8_b', size164, [size164]u8{}.len, [(int((i8_a * u8_a) | u8_b) & 1023) + 1]u8{}.len, stored164, [stored164]u8{}.len) // #164
	c.compare('(i8_a * u8_a) | u8_b', size164, value_164()) // #164
	c.compare('stored (i8_a * u8_a) | u8_b', stored164, from_copy_164()) // #164
	c.check('(i8_a & u8_a) + u8_b', size165, [size165]u8{}.len, [(int((i8_a & u8_a) + u8_b) & 1023) + 1]u8{}.len, stored165, [stored165]u8{}.len) // #165
	c.compare('(i8_a & u8_a) + u8_b', size165, value_165()) // #165
	c.compare('stored (i8_a & u8_a) + u8_b', stored165, from_copy_165()) // #165
	c.check('(i8_a & u8_a) * u8_b', size166, [size166]u8{}.len, [(int((i8_a & u8_a) * u8_b) & 1023) + 1]u8{}.len, stored166, [stored166]u8{}.len) // #166
	c.compare('(i8_a & u8_a) * u8_b', size166, value_166()) // #166
	c.compare('stored (i8_a & u8_a) * u8_b', stored166, from_copy_166()) // #166
	c.check('(i8_a & u8_a) / u8_b', size167, [size167]u8{}.len, [(int((i8_a & u8_a) / u8_b) & 1023) + 1]u8{}.len, stored167, [stored167]u8{}.len) // #167
	c.check('(i8_a & u8_a) % u8_b', size168, [size168]u8{}.len, [(int((i8_a & u8_a) % u8_b) & 1023) + 1]u8{}.len, stored168, [stored168]u8{}.len) // #168
	c.check('(i8_a & u8_a) | u8_b', size169, [size169]u8{}.len, [(int((i8_a & u8_a) | u8_b) & 1023) + 1]u8{}.len, stored169, [stored169]u8{}.len) // #169
	c.compare('(i8_a & u8_a) | u8_b', size169, value_169()) // #169
	c.compare('stored (i8_a & u8_a) | u8_b', stored169, from_copy_169()) // #169
	c.check('(i8_a | u8_a) + u8_b', size170, [size170]u8{}.len, [(int((i8_a | u8_a) + u8_b) & 1023) + 1]u8{}.len, stored170, [stored170]u8{}.len) // #170
	c.compare('(i8_a | u8_a) + u8_b', size170, value_170()) // #170
	c.compare('stored (i8_a | u8_a) + u8_b', stored170, from_copy_170()) // #170
	c.check('(i8_a | u8_a) * u8_b', size171, [size171]u8{}.len, [(int((i8_a | u8_a) * u8_b) & 1023) + 1]u8{}.len, stored171, [stored171]u8{}.len) // #171
	c.compare('(i8_a | u8_a) * u8_b', size171, value_171()) // #171
	c.compare('stored (i8_a | u8_a) * u8_b', stored171, from_copy_171()) // #171
	c.check('(i8_a | u8_a) / u8_b', size172, [size172]u8{}.len, [(int((i8_a | u8_a) / u8_b) & 1023) + 1]u8{}.len, stored172, [stored172]u8{}.len) // #172
	c.check('(i8_a | u8_a) % u8_b', size173, [size173]u8{}.len, [(int((i8_a | u8_a) % u8_b) & 1023) + 1]u8{}.len, stored173, [stored173]u8{}.len) // #173
	c.check('(i8_a | u8_a) | u8_b', size174, [size174]u8{}.len, [(int((i8_a | u8_a) | u8_b) & 1023) + 1]u8{}.len, stored174, [stored174]u8{}.len) // #174
	c.compare('(i8_a | u8_a) | u8_b', size174, value_174()) // #174
	c.compare('stored (i8_a | u8_a) | u8_b', stored174, from_copy_174()) // #174
	c.check('(i8_a ^ u8_a) + u8_b', size175, [size175]u8{}.len, [(int((i8_a ^ u8_a) + u8_b) & 1023) + 1]u8{}.len, stored175, [stored175]u8{}.len) // #175
	c.compare('(i8_a ^ u8_a) + u8_b', size175, value_175()) // #175
	c.compare('stored (i8_a ^ u8_a) + u8_b', stored175, from_copy_175()) // #175
	c.check('(i8_a ^ u8_a) * u8_b', size176, [size176]u8{}.len, [(int((i8_a ^ u8_a) * u8_b) & 1023) + 1]u8{}.len, stored176, [stored176]u8{}.len) // #176
	c.compare('(i8_a ^ u8_a) * u8_b', size176, value_176()) // #176
	c.compare('stored (i8_a ^ u8_a) * u8_b', stored176, from_copy_176()) // #176
	c.check('(i8_a ^ u8_a) / u8_b', size177, [size177]u8{}.len, [(int((i8_a ^ u8_a) / u8_b) & 1023) + 1]u8{}.len, stored177, [stored177]u8{}.len) // #177
	c.check('(i8_a ^ u8_a) % u8_b', size178, [size178]u8{}.len, [(int((i8_a ^ u8_a) % u8_b) & 1023) + 1]u8{}.len, stored178, [stored178]u8{}.len) // #178
	c.check('(i8_a ^ u8_a) | u8_b', size179, [size179]u8{}.len, [(int((i8_a ^ u8_a) | u8_b) & 1023) + 1]u8{}.len, stored179, [stored179]u8{}.len) // #179
	c.compare('(i8_a ^ u8_a) | u8_b', size179, value_179()) // #179
	c.compare('stored (i8_a ^ u8_a) | u8_b', stored179, from_copy_179()) // #179
}

fn part6(mut c Counter) {
	c.check('(i16_a + u16_a) + int_b', size180, [size180]u8{}.len, [(int((i16_a + u16_a) + int_b) & 1023) + 1]u8{}.len, stored180, [stored180]u8{}.len) // #180
	c.compare('(i16_a + u16_a) + int_b', size180, value_180()) // #180
	c.compare('stored (i16_a + u16_a) + int_b', stored180, from_copy_180()) // #180
	c.check('(i16_a + u16_a) * int_b', size181, [size181]u8{}.len, [(int((i16_a + u16_a) * int_b) & 1023) + 1]u8{}.len, stored181, [stored181]u8{}.len) // #181
	c.compare('(i16_a + u16_a) * int_b', size181, value_181()) // #181
	c.compare('stored (i16_a + u16_a) * int_b', stored181, from_copy_181()) // #181
	c.check('(i16_a + u16_a) / int_b', size182, [size182]u8{}.len, [(int((i16_a + u16_a) / int_b) & 1023) + 1]u8{}.len, stored182, [stored182]u8{}.len) // #182
	c.check('(i16_a + u16_a) % int_b', size183, [size183]u8{}.len, [(int((i16_a + u16_a) % int_b) & 1023) + 1]u8{}.len, stored183, [stored183]u8{}.len) // #183
	c.check('(i16_a + u16_a) | int_b', size184, [size184]u8{}.len, [(int((i16_a + u16_a) | int_b) & 1023) + 1]u8{}.len, stored184, [stored184]u8{}.len) // #184
	c.compare('(i16_a + u16_a) | int_b', size184, value_184()) // #184
	c.compare('stored (i16_a + u16_a) | int_b', stored184, from_copy_184()) // #184
	c.check('(i16_a - u16_a) + int_b', size185, [size185]u8{}.len, [(int((i16_a - u16_a) + int_b) & 1023) + 1]u8{}.len, stored185, [stored185]u8{}.len) // #185
	c.compare('(i16_a - u16_a) + int_b', size185, value_185()) // #185
	c.compare('stored (i16_a - u16_a) + int_b', stored185, from_copy_185()) // #185
	c.check('(i16_a - u16_a) * int_b', size186, [size186]u8{}.len, [(int((i16_a - u16_a) * int_b) & 1023) + 1]u8{}.len, stored186, [stored186]u8{}.len) // #186
	c.compare('(i16_a - u16_a) * int_b', size186, value_186()) // #186
	c.compare('stored (i16_a - u16_a) * int_b', stored186, from_copy_186()) // #186
	c.check('(i16_a - u16_a) / int_b', size187, [size187]u8{}.len, [(int((i16_a - u16_a) / int_b) & 1023) + 1]u8{}.len, stored187, [stored187]u8{}.len) // #187
	c.check('(i16_a - u16_a) % int_b', size188, [size188]u8{}.len, [(int((i16_a - u16_a) % int_b) & 1023) + 1]u8{}.len, stored188, [stored188]u8{}.len) // #188
	c.check('(i16_a - u16_a) | int_b', size189, [size189]u8{}.len, [(int((i16_a - u16_a) | int_b) & 1023) + 1]u8{}.len, stored189, [stored189]u8{}.len) // #189
	c.compare('(i16_a - u16_a) | int_b', size189, value_189()) // #189
	c.compare('stored (i16_a - u16_a) | int_b', stored189, from_copy_189()) // #189
	c.check('(i16_a * u16_a) + int_b', size190, [size190]u8{}.len, [(int((i16_a * u16_a) + int_b) & 1023) + 1]u8{}.len, stored190, [stored190]u8{}.len) // #190
	c.compare('(i16_a * u16_a) + int_b', size190, value_190()) // #190
	c.compare('stored (i16_a * u16_a) + int_b', stored190, from_copy_190()) // #190
	c.check('(i16_a * u16_a) * int_b', size191, [size191]u8{}.len, [(int((i16_a * u16_a) * int_b) & 1023) + 1]u8{}.len, stored191, [stored191]u8{}.len) // #191
	c.compare('(i16_a * u16_a) * int_b', size191, value_191()) // #191
	c.compare('stored (i16_a * u16_a) * int_b', stored191, from_copy_191()) // #191
	c.check('(i16_a * u16_a) / int_b', size192, [size192]u8{}.len, [(int((i16_a * u16_a) / int_b) & 1023) + 1]u8{}.len, stored192, [stored192]u8{}.len) // #192
	c.check('(i16_a * u16_a) % int_b', size193, [size193]u8{}.len, [(int((i16_a * u16_a) % int_b) & 1023) + 1]u8{}.len, stored193, [stored193]u8{}.len) // #193
	c.check('(i16_a * u16_a) | int_b', size194, [size194]u8{}.len, [(int((i16_a * u16_a) | int_b) & 1023) + 1]u8{}.len, stored194, [stored194]u8{}.len) // #194
	c.compare('(i16_a * u16_a) | int_b', size194, value_194()) // #194
	c.compare('stored (i16_a * u16_a) | int_b', stored194, from_copy_194()) // #194
	c.check('(i16_a & u16_a) + int_b', size195, [size195]u8{}.len, [(int((i16_a & u16_a) + int_b) & 1023) + 1]u8{}.len, stored195, [stored195]u8{}.len) // #195
	c.compare('(i16_a & u16_a) + int_b', size195, value_195()) // #195
	c.compare('stored (i16_a & u16_a) + int_b', stored195, from_copy_195()) // #195
	c.check('(i16_a & u16_a) * int_b', size196, [size196]u8{}.len, [(int((i16_a & u16_a) * int_b) & 1023) + 1]u8{}.len, stored196, [stored196]u8{}.len) // #196
	c.compare('(i16_a & u16_a) * int_b', size196, value_196()) // #196
	c.compare('stored (i16_a & u16_a) * int_b', stored196, from_copy_196()) // #196
	c.check('(i16_a & u16_a) / int_b', size197, [size197]u8{}.len, [(int((i16_a & u16_a) / int_b) & 1023) + 1]u8{}.len, stored197, [stored197]u8{}.len) // #197
	c.check('(i16_a & u16_a) % int_b', size198, [size198]u8{}.len, [(int((i16_a & u16_a) % int_b) & 1023) + 1]u8{}.len, stored198, [stored198]u8{}.len) // #198
	c.check('(i16_a & u16_a) | int_b', size199, [size199]u8{}.len, [(int((i16_a & u16_a) | int_b) & 1023) + 1]u8{}.len, stored199, [stored199]u8{}.len) // #199
	c.compare('(i16_a & u16_a) | int_b', size199, value_199()) // #199
	c.compare('stored (i16_a & u16_a) | int_b', stored199, from_copy_199()) // #199
	c.check('(i16_a | u16_a) + int_b', size200, [size200]u8{}.len, [(int((i16_a | u16_a) + int_b) & 1023) + 1]u8{}.len, stored200, [stored200]u8{}.len) // #200
	c.compare('(i16_a | u16_a) + int_b', size200, value_200()) // #200
	c.compare('stored (i16_a | u16_a) + int_b', stored200, from_copy_200()) // #200
	c.check('(i16_a | u16_a) * int_b', size201, [size201]u8{}.len, [(int((i16_a | u16_a) * int_b) & 1023) + 1]u8{}.len, stored201, [stored201]u8{}.len) // #201
	c.compare('(i16_a | u16_a) * int_b', size201, value_201()) // #201
	c.compare('stored (i16_a | u16_a) * int_b', stored201, from_copy_201()) // #201
	c.check('(i16_a | u16_a) / int_b', size202, [size202]u8{}.len, [(int((i16_a | u16_a) / int_b) & 1023) + 1]u8{}.len, stored202, [stored202]u8{}.len) // #202
	c.check('(i16_a | u16_a) % int_b', size203, [size203]u8{}.len, [(int((i16_a | u16_a) % int_b) & 1023) + 1]u8{}.len, stored203, [stored203]u8{}.len) // #203
	c.check('(i16_a | u16_a) | int_b', size204, [size204]u8{}.len, [(int((i16_a | u16_a) | int_b) & 1023) + 1]u8{}.len, stored204, [stored204]u8{}.len) // #204
	c.compare('(i16_a | u16_a) | int_b', size204, value_204()) // #204
	c.compare('stored (i16_a | u16_a) | int_b', stored204, from_copy_204()) // #204
	c.check('(i16_a ^ u16_a) + int_b', size205, [size205]u8{}.len, [(int((i16_a ^ u16_a) + int_b) & 1023) + 1]u8{}.len, stored205, [stored205]u8{}.len) // #205
	c.compare('(i16_a ^ u16_a) + int_b', size205, value_205()) // #205
	c.compare('stored (i16_a ^ u16_a) + int_b', stored205, from_copy_205()) // #205
	c.check('(i16_a ^ u16_a) * int_b', size206, [size206]u8{}.len, [(int((i16_a ^ u16_a) * int_b) & 1023) + 1]u8{}.len, stored206, [stored206]u8{}.len) // #206
	c.compare('(i16_a ^ u16_a) * int_b', size206, value_206()) // #206
	c.compare('stored (i16_a ^ u16_a) * int_b', stored206, from_copy_206()) // #206
	c.check('(i16_a ^ u16_a) / int_b', size207, [size207]u8{}.len, [(int((i16_a ^ u16_a) / int_b) & 1023) + 1]u8{}.len, stored207, [stored207]u8{}.len) // #207
	c.check('(i16_a ^ u16_a) % int_b', size208, [size208]u8{}.len, [(int((i16_a ^ u16_a) % int_b) & 1023) + 1]u8{}.len, stored208, [stored208]u8{}.len) // #208
	c.check('(i16_a ^ u16_a) | int_b', size209, [size209]u8{}.len, [(int((i16_a ^ u16_a) | int_b) & 1023) + 1]u8{}.len, stored209, [stored209]u8{}.len) // #209
	c.compare('(i16_a ^ u16_a) | int_b', size209, value_209()) // #209
	c.compare('stored (i16_a ^ u16_a) | int_b', stored209, from_copy_209()) // #209
}

fn part7(mut c Counter) {
	c.check('(u32_b + i64_b) + lit_b', size210, [size210]u8{}.len, [(int((u32_b + i64_b) + lit_b) & 1023) + 1]u8{}.len, stored210, [stored210]u8{}.len) // #210
	c.compare('(u32_b + i64_b) + lit_b', size210, value_210()) // #210
	c.compare('stored (u32_b + i64_b) + lit_b', stored210, from_copy_210()) // #210
	c.check('(u32_b + i64_b) * lit_b', size211, [size211]u8{}.len, [(int((u32_b + i64_b) * lit_b) & 1023) + 1]u8{}.len, stored211, [stored211]u8{}.len) // #211
	c.compare('(u32_b + i64_b) * lit_b', size211, value_211()) // #211
	c.compare('stored (u32_b + i64_b) * lit_b', stored211, from_copy_211()) // #211
	c.check('(u32_b + i64_b) / lit_b', size212, [size212]u8{}.len, [(int((u32_b + i64_b) / lit_b) & 1023) + 1]u8{}.len, stored212, [stored212]u8{}.len) // #212
	c.check('(u32_b + i64_b) % lit_b', size213, [size213]u8{}.len, [(int((u32_b + i64_b) % lit_b) & 1023) + 1]u8{}.len, stored213, [stored213]u8{}.len) // #213
	c.check('(u32_b + i64_b) | lit_b', size214, [size214]u8{}.len, [(int((u32_b + i64_b) | lit_b) & 1023) + 1]u8{}.len, stored214, [stored214]u8{}.len) // #214
	c.compare('(u32_b + i64_b) | lit_b', size214, value_214()) // #214
	c.compare('stored (u32_b + i64_b) | lit_b', stored214, from_copy_214()) // #214
	c.check('(u32_b - i64_b) + lit_b', size215, [size215]u8{}.len, [(int((u32_b - i64_b) + lit_b) & 1023) + 1]u8{}.len, stored215, [stored215]u8{}.len) // #215
	c.compare('(u32_b - i64_b) + lit_b', size215, value_215()) // #215
	c.compare('stored (u32_b - i64_b) + lit_b', stored215, from_copy_215()) // #215
	c.check('(u32_b - i64_b) * lit_b', size216, [size216]u8{}.len, [(int((u32_b - i64_b) * lit_b) & 1023) + 1]u8{}.len, stored216, [stored216]u8{}.len) // #216
	c.compare('(u32_b - i64_b) * lit_b', size216, value_216()) // #216
	c.compare('stored (u32_b - i64_b) * lit_b', stored216, from_copy_216()) // #216
	c.check('(u32_b - i64_b) / lit_b', size217, [size217]u8{}.len, [(int((u32_b - i64_b) / lit_b) & 1023) + 1]u8{}.len, stored217, [stored217]u8{}.len) // #217
	c.check('(u32_b - i64_b) % lit_b', size218, [size218]u8{}.len, [(int((u32_b - i64_b) % lit_b) & 1023) + 1]u8{}.len, stored218, [stored218]u8{}.len) // #218
	c.check('(u32_b - i64_b) | lit_b', size219, [size219]u8{}.len, [(int((u32_b - i64_b) | lit_b) & 1023) + 1]u8{}.len, stored219, [stored219]u8{}.len) // #219
	c.compare('(u32_b - i64_b) | lit_b', size219, value_219()) // #219
	c.compare('stored (u32_b - i64_b) | lit_b', stored219, from_copy_219()) // #219
	c.check('(u32_b * i64_b) + lit_b', size220, [size220]u8{}.len, [(int((u32_b * i64_b) + lit_b) & 1023) + 1]u8{}.len, stored220, [stored220]u8{}.len) // #220
	c.compare('(u32_b * i64_b) + lit_b', size220, value_220()) // #220
	c.compare('stored (u32_b * i64_b) + lit_b', stored220, from_copy_220()) // #220
	c.check('(u32_b * i64_b) * lit_b', size221, [size221]u8{}.len, [(int((u32_b * i64_b) * lit_b) & 1023) + 1]u8{}.len, stored221, [stored221]u8{}.len) // #221
	c.compare('(u32_b * i64_b) * lit_b', size221, value_221()) // #221
	c.compare('stored (u32_b * i64_b) * lit_b', stored221, from_copy_221()) // #221
	c.check('(u32_b * i64_b) / lit_b', size222, [size222]u8{}.len, [(int((u32_b * i64_b) / lit_b) & 1023) + 1]u8{}.len, stored222, [stored222]u8{}.len) // #222
	c.check('(u32_b * i64_b) % lit_b', size223, [size223]u8{}.len, [(int((u32_b * i64_b) % lit_b) & 1023) + 1]u8{}.len, stored223, [stored223]u8{}.len) // #223
	c.check('(u32_b * i64_b) | lit_b', size224, [size224]u8{}.len, [(int((u32_b * i64_b) | lit_b) & 1023) + 1]u8{}.len, stored224, [stored224]u8{}.len) // #224
	c.compare('(u32_b * i64_b) | lit_b', size224, value_224()) // #224
	c.compare('stored (u32_b * i64_b) | lit_b', stored224, from_copy_224()) // #224
	c.check('(u32_b & i64_b) + lit_b', size225, [size225]u8{}.len, [(int((u32_b & i64_b) + lit_b) & 1023) + 1]u8{}.len, stored225, [stored225]u8{}.len) // #225
	c.compare('(u32_b & i64_b) + lit_b', size225, value_225()) // #225
	c.compare('stored (u32_b & i64_b) + lit_b', stored225, from_copy_225()) // #225
	c.check('(u32_b & i64_b) * lit_b', size226, [size226]u8{}.len, [(int((u32_b & i64_b) * lit_b) & 1023) + 1]u8{}.len, stored226, [stored226]u8{}.len) // #226
	c.compare('(u32_b & i64_b) * lit_b', size226, value_226()) // #226
	c.compare('stored (u32_b & i64_b) * lit_b', stored226, from_copy_226()) // #226
	c.check('(u32_b & i64_b) / lit_b', size227, [size227]u8{}.len, [(int((u32_b & i64_b) / lit_b) & 1023) + 1]u8{}.len, stored227, [stored227]u8{}.len) // #227
	c.check('(u32_b & i64_b) % lit_b', size228, [size228]u8{}.len, [(int((u32_b & i64_b) % lit_b) & 1023) + 1]u8{}.len, stored228, [stored228]u8{}.len) // #228
	c.check('(u32_b & i64_b) | lit_b', size229, [size229]u8{}.len, [(int((u32_b & i64_b) | lit_b) & 1023) + 1]u8{}.len, stored229, [stored229]u8{}.len) // #229
	c.compare('(u32_b & i64_b) | lit_b', size229, value_229()) // #229
	c.compare('stored (u32_b & i64_b) | lit_b', stored229, from_copy_229()) // #229
	c.check('(u32_b | i64_b) + lit_b', size230, [size230]u8{}.len, [(int((u32_b | i64_b) + lit_b) & 1023) + 1]u8{}.len, stored230, [stored230]u8{}.len) // #230
	c.compare('(u32_b | i64_b) + lit_b', size230, value_230()) // #230
	c.compare('stored (u32_b | i64_b) + lit_b', stored230, from_copy_230()) // #230
	c.check('(u32_b | i64_b) * lit_b', size231, [size231]u8{}.len, [(int((u32_b | i64_b) * lit_b) & 1023) + 1]u8{}.len, stored231, [stored231]u8{}.len) // #231
	c.compare('(u32_b | i64_b) * lit_b', size231, value_231()) // #231
	c.compare('stored (u32_b | i64_b) * lit_b', stored231, from_copy_231()) // #231
	c.check('(u32_b | i64_b) / lit_b', size232, [size232]u8{}.len, [(int((u32_b | i64_b) / lit_b) & 1023) + 1]u8{}.len, stored232, [stored232]u8{}.len) // #232
	c.check('(u32_b | i64_b) % lit_b', size233, [size233]u8{}.len, [(int((u32_b | i64_b) % lit_b) & 1023) + 1]u8{}.len, stored233, [stored233]u8{}.len) // #233
	c.check('(u32_b | i64_b) | lit_b', size234, [size234]u8{}.len, [(int((u32_b | i64_b) | lit_b) & 1023) + 1]u8{}.len, stored234, [stored234]u8{}.len) // #234
	c.compare('(u32_b | i64_b) | lit_b', size234, value_234()) // #234
	c.compare('stored (u32_b | i64_b) | lit_b', stored234, from_copy_234()) // #234
	c.check('(u32_b ^ i64_b) + lit_b', size235, [size235]u8{}.len, [(int((u32_b ^ i64_b) + lit_b) & 1023) + 1]u8{}.len, stored235, [stored235]u8{}.len) // #235
	c.compare('(u32_b ^ i64_b) + lit_b', size235, value_235()) // #235
	c.compare('stored (u32_b ^ i64_b) + lit_b', stored235, from_copy_235()) // #235
	c.check('(u32_b ^ i64_b) * lit_b', size236, [size236]u8{}.len, [(int((u32_b ^ i64_b) * lit_b) & 1023) + 1]u8{}.len, stored236, [stored236]u8{}.len) // #236
	c.compare('(u32_b ^ i64_b) * lit_b', size236, value_236()) // #236
	c.compare('stored (u32_b ^ i64_b) * lit_b', stored236, from_copy_236()) // #236
	c.check('(u32_b ^ i64_b) / lit_b', size237, [size237]u8{}.len, [(int((u32_b ^ i64_b) / lit_b) & 1023) + 1]u8{}.len, stored237, [stored237]u8{}.len) // #237
	c.check('(u32_b ^ i64_b) % lit_b', size238, [size238]u8{}.len, [(int((u32_b ^ i64_b) % lit_b) & 1023) + 1]u8{}.len, stored238, [stored238]u8{}.len) // #238
	c.check('(u32_b ^ i64_b) | lit_b', size239, [size239]u8{}.len, [(int((u32_b ^ i64_b) | lit_b) & 1023) + 1]u8{}.len, stored239, [stored239]u8{}.len) // #239
	c.compare('(u32_b ^ i64_b) | lit_b', size239, value_239()) // #239
	c.compare('stored (u32_b ^ i64_b) | lit_b', stored239, from_copy_239()) // #239
}

fn main() {
	mut c := Counter{}
	part0(mut c)
	part1(mut c)
	part2(mut c)
	part3(mut c)
	part4(mut c)
	part5(mut c)
	part6(mut c)
	part7(mut c)
	println('different lengths: ${c.lengths}')
	eprintln('different functions: ${c.functions}')
}
