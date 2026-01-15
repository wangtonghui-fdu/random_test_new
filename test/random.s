.data


mydata:
.byte 0x00

.text
.globl  main
.type   main, @function            

main:

movigl GR1 0x0128||
movigh GR1 0x0107||
movigl GR0 0x0000||
movigh GR0 0x0000||
||store32 GR0 GR1 0x0000
movg2c GR0||



initial:
movigl GR2 0xC60A||
movigh GR2 0x61CB||
movigl GR12 0x0308||

#pc = 0x00000160 initial
movigh GR12 0x61F8||
movigl GR29 0x4001||
movigh GR29 0x0000||
movg2c GR29||

#pc = 0x00000170 initial
add GR23 GR2 GR12||
nop||
nop||
nop||
nop||
nop||

#pc = 0x00000188 initial
movc2g GR29||
movigl GR15 0x4001||
movigh GR15 0x0000||
movg2c GR15||

#pc = 0x00000198 initial
addi GR16 GR23 0x1ff||
nop||
nop||
nop||
nop||
nop||

#pc = 0x000001B0 initial
movc2g GR2||
movigl GR11 0x000E||
movigh GR11 0x0000||
sra GR0 GR15 GR11||
nop||
nop||
nop||
nop||
nop||

#pc = 0x000001D4 initial
movc2g GR22||
jmp first||
subc GR21 GR11 GR16||
nop||
nop||
nop||
nop||
nop||

#pc = 0x000001F4 initial
movc2g GR7||
movigl GR15 0x4001||
movigh GR15 0x0000||
movg2c GR15||

#pc = 0x00000204 initial
addic GR6 GR11 0x584||
nop||
nop||
nop||
nop||
nop||

#pc = 0x0000021C initial
movc2g GR0||

function_alu:
movigl GR11 0x0EC5||
movigh GR11 0xBF26||
movigl GR1 0x8FDC||

#pc = 0x0000022C function_alu
movigh GR1 0x0003||
movigl GR3 0xA6C2||store32 GR31 GR1 0x000
movigh GR3 0x0626||
movigl GR21 0x3633||

#pc = 0x00000240 function_alu
movigh GR21 0xF20B||
movigl GR17 0x4000||
movigh GR17 0x0000||
movg2c GR17||

#pc = 0x00000250 function_alu
sub GR16 GR3 GR21||
nop||
nop||
nop||
nop||
nop||

#pc = 0x00000268 function_alu
movc2g GR26||
movigl GR8 0x8FDC||
movigh GR8 0x0003||
ret|load32 GR31 GR8 0x000|

#pc = 0x0000027C function_alu
and GR19 GR17 GR1||
bclr GR1 0x16||

function_mem:
movigl GR17 0x354B||
movigh GR17 0x4C4B||
movigl GR27 0x220C||

#pc = 0x00000290 function_mem
movigh GR27 0x0002||
||store32 GR31 GR27 0x000
movigl GR3 0x62A2||
movigh GR3 0xBE47||

#pc = 0x000002A0 function_mem
movigl GR0 0x220C||
movigh GR0 0x0002||
|load32 GR31 GR0 0x000|
ret||

#pc = 0x000002B0 function_mem
movigl GR29 0x8676||
movigh GR29 0x10E5||
addi GR11 GR29 0x234||
nop||
nop||
nop||
nop||
nop||

#pc = 0x000002D0 function_mem
movc2g GR13||
movigl GR24 0x4001||
movigh GR24 0x0000||
movg2c GR24||

#pc = 0x000002E0 function_mem
sub GR9 GR11 GR3||
nop||
nop||
nop||
nop||
nop||

#pc = 0x000002F8 function_mem
movc2g GR22||

function_io:
movigl GR1 0x60E0||
movigh GR1 0xA16A||
movigl GR15 0xE2C4||

#pc = 0x00000308 function_io
movigh GR15 0x0004||
||store32 GR31 GR15 0x000
movigl GR7 0xF23E||
movigh GR7 0x3D87||

#pc = 0x00000318 function_io
movigl GR16 0xE2C4||
movigh GR16 0x0004||
|load32 GR31 GR16 0x000|
ret||

#pc = 0x00000328 function_io
movigl GR12 0x6201||
movigh GR12 0x5704||
bfext GR3 GR12 0x10 0x05||
cbw GR27 GR3||

function_branch:
movigl GR2 0x8E5D||
movigh GR2 0x3C97||
movigl GR20 0x98A0||

#pc = 0x00000344 function_branch
movigh GR20 0x0001||
||store32 GR31 GR20 0x000
movigl GR8 0xB8D9||
movigh GR8 0xACE1||

#pc = 0x00000354 function_branch
movigl GR12 0x98A0||
movigh GR12 0x0001||
|load32 GR31 GR12 0x000|
ret||

#pc = 0x00000364 function_branch
movigl GR6 0x49BC||
movigh GR6 0x42BE||
addi GR9 GR6 0x3e0||
nop||
nop||
nop||
nop||
nop||

#pc = 0x00000384 function_branch
movc2g GR19||
xor GR13 GR9 GR20||

function_load_store:
movigl GR7 0x01FB||
movigh GR7 0x1E6A||
movigl GR24 0xE15C||

#pc = 0x00000398 function_load_store
movigh GR24 0x0001||
||store32 GR31 GR24 0x000
movigl GR6 0x460B||
movigh GR6 0xD72B||

#pc = 0x000003A8 function_load_store
movigl GR5 0xE15C||
movigh GR5 0x0001||
|load32 GR31 GR5 0x000|
ret||

#pc = 0x000003B8 function_load_store
movigl GR28 0x8149||
movigh GR28 0x1DB4||
addc GR19 GR28 GR7||
nop||
nop||
nop||
nop||
nop||

#pc = 0x000003D8 function_load_store
movc2g GR10||
movigl GR24 0x4000||
movigh GR24 0x0000||
movg2c GR24||

#pc = 0x000003E8 function_load_store
addic GR11 GR7 0x232||
nop||
nop||
nop||
nop||
nop||

#pc = 0x00000400 function_load_store
movc2g GR20||

first:
movigl GR8 0x000E||
movigh GR8 0x0000||
gei GR8 0x04a||
nop||
nop||
nop||
nop||
nop||

#pc = 0x00000424 first
movc2g GR13||
call function_io||
subc GR14 GR11 GR8||
nop||
nop||
nop||
nop||
nop||

#pc = 0x00000444 first
movc2g GR27||
addc GR4 GR8 GR5||
nop||
nop||
nop||
nop||
nop||

#pc = 0x00000460 first
movc2g GR2||
call function_load_store||
bclr GR5 0x02||
movigl GR1 0x4001||

#pc = 0x00000470 first
movigh GR1 0x0000||
movg2c GR1||
addi GR15 GR14 0x75a||
nop||
nop||
nop||
nop||
nop||

#pc = 0x00000490 first
movc2g GR8||
movigl GR28 0x0012||
movigh GR28 0x0000||
sl GR26 GR15 GR28||
nop||
nop||
nop||
nop||
nop||

#pc = 0x000004B4 first
movc2g GR5||
movigl GR16 0xFF81||
movigh GR16 0xFFFF||
neqi GR16 0x01b||
nop||
nop||
nop||
nop||
nop||

#pc = 0x000004D8 first
movc2g GR18||
movigl GR16 0x0000||
movigh GR16 0x0000||
movg2c GR16||

#pc = 0x000004E8 first
movigl GR26 0x1AD9||
movigh GR26 0x0007||
addic GR25 GR26 0x625||
movigl GR1 0xB6FD||store16 GR16 GR25 0x1C0

#pc = 0x00000500 first
movigh GR1 0xB5BE|load16 GR20 GR25 0x1C0|
movigl GR6 0xFDDE||
movigh GR6 0x4A41||
and GR23 GR1 GR6||

#pc = 0x00000510 first
sub GR27 GR1 GR6||
nop||store8 GR27 GR23 0x12E
nop||
nop||
nop||
nop||

#pc = 0x0000052C first
movc2g GR8||
movigl GR28 0x4368||
movigh GR28 0xCFFC||
movigl GR10 0x9C0A||

#pc = 0x0000053C first
movigh GR10 0xEDB8||
fssub GR9 GR28 GR10||
movigl GR7 0x000A||
movigh GR7 0x0000||

#pc = 0x0000054C first
sl GR0 GR24 GR7||
nop||
nop||
nop||
nop||
nop||

#pc = 0x00000564 first
movc2g GR1||
bfst GR17 GR9 0x10 0x17||
movigl GR2 0x00A4||
movigh GR2 0x0000||

#pc = 0x00000574 first
gti GR2 0x138||
nop||
nop||
nop||
nop||
nop||

#pc = 0x0000058C first
movc2g GR12||
movigl GR29 0xFDF8||
movigh GR29 0xAAF7||
movigl GR6 0x3F0F||

#pc = 0x0000059C first
movigh GR6 0x550F||
and GR4 GR29 GR6||
movigl GR22 0x69A1||store8 GR2 GR4 0x1D1
movigh GR22 0x0002|load8 GR5 GR4 0x1D1|

#pc = 0x000005B8 first
max GR26 GR6 GR17||fcvtsu GR29 GR10
movigl GR29 0x0000||store8 GR26 GR22 0x022
movigh GR29 0x0000||
geu GR24 GR29||
nop||
nop||
nop||
nop||
nop||

#pc = 0x000005E0 first
movc2g GR11||
movigl GR7 0x0005||
movigh GR7 0x0000||
sl GR29 GR29 GR7||
nop||
nop||
nop||
nop||
nop||

#pc = 0x00000604 first
movc2g GR21||
movigl GR28 0x9B32||
movigh GR28 0x0000||
movigl GR6 0xBFCB||store16 GR7 GR28 0x1D9

#pc = 0x0000061C first
movigh GR6 0x0005|load16 GR29 GR28 0x1D9|
xor GR25 GR0 GR20||fcvtsu GR19 GR9
movigl GR19 0x0000||storeu8 GR25 GR6 0x0a5
movigh GR19 0x0000||

#pc = 0x00000634 first
addc GR25 GR9 GR2||
nop||
nop||
nop||
nop||
nop||

#pc = 0x0000064C first
movc2g GR26||
bfext GR0 GR19 0x09 0x16||
movigl GR13 0x000E||
movigh GR13 0x0000||

#pc = 0x0000065C first
srl GR18 GR19 GR13||
nop||
nop||
nop||
nop||
nop||

#pc = 0x00000674 first
movc2g GR0||
movigl GR7 0x00F7||
movigh GR7 0x0000||
eqi GR7 0x158||
nop||
nop||
nop||
nop||
nop||

#pc = 0x00000698 first
movc2g GR1||
movigl GR8 0x7166||
movigh GR8 0x0004||
movigl GR9 0xC3E4||store8 GR7 GR8 0x0F4

#pc = 0x000006B0 first
movigh GR9 0x0005|load8 GR16 GR8 0x0F4|
movigl GR11 0x4001||
movigh GR11 0x0000||
movg2c GR11||

#pc = 0x000006C0 first
addic GR13 GR14 0x0e7||
nop||storeu16 GR13 GR9 0x018
nop||
nop||
nop||
nop||

#pc = 0x000006DC first
movc2g GR11||
movigl GR22 0xBC45||
movigh GR22 0xCD94||
fseq GR10 GR22||
nop||
nop||
nop||
nop||
nop||

#pc = 0x00000700 first
movc2g GR26||
le GR0 GR14||
nop||
nop||
nop||
nop||
nop||

#pc = 0x0000071C first
movc2g GR15||
bclr GR4 0x11||
movigl GR14 0x0064||
movigh GR14 0x0000||

#pc = 0x0000072C first
gti GR14 0x064||
nop||
nop||
nop||
nop||
nop||

#pc = 0x00000744 first
movc2g GR20||
min GR7 GR14 GR10||
movigl GR0 0x57BD||
movigh GR0 0x0007||

#pc = 0x00000754 first
addi GR27 GR0 0x449||
movigl GR14 0x4FBA||store8 GR14 GR27 0x158
movigh GR14 0x0001|load8 GR28 GR27 0x158|
addc GR24 GR0 GR13||
nop||store16 GR24 GR14 0x08C
nop||
nop||
nop||
nop||

#pc = 0x00000788 first
movc2g GR29||fcvtus GR12 GR10
movigl GR12 0x0000||
movigh GR12 0x0000||
neq GR19 GR18||
nop||
nop||
nop||
nop||
nop||

#pc = 0x000007AC first
movc2g GR5||
ltu GR12 GR22||
nop||
nop||
nop||
nop||
nop||

#pc = 0x000007C8 first
movc2g GR10||
xor GR20 GR12 GR25||
or GR3 GR12 GR0||
movigl GR3 0xBE07||

#pc = 0x000007D8 first
movigh GR3 0x0007||
movigl GR4 0xEDBB||store8 GR7 GR3 0x100
movigh GR4 0xA223|load8 GR19 GR3 0x100|
movigl GR12 0x794B||

#pc = 0x000007F0 first
movigh GR12 0x5DE0||
add GR1 GR4 GR12||
subc GR24 GR4 GR12||
nop||storeu16 GR24 GR1 0x15f
nop||
nop||
nop||
nop||

#pc = 0x00000814 first
movc2g GR21||
movigl GR26 0xF239||
movigh GR26 0xB562||
fsgt GR22 GR26||
nop||
nop||
nop||
nop||
nop||

#pc = 0x00000838 first
movc2g GR22||
min GR20 GR25 GR24||
subc GR20 GR15 GR8||
nop||
nop||
nop||
nop||
nop||

#pc = 0x00000858 first
movc2g GR21||
movigl GR5 0xD3AB||
movigh GR5 0x3B17||
movigl GR6 0xFFAB||

#pc = 0x00000868 first
movigh GR6 0xFFFF||
eq GR5 GR6||
nop||
nop||
nop||
nop||
nop||

#pc = 0x00000884 first
movc2g GR24||
movigl GR29 0x0000||
movigh GR29 0x0000||
movg2c GR29||

#pc = 0x00000894 first
movigl GR4 0x092C||
movigh GR4 0x5E14||
movigl GR9 0x2390||
movigh GR9 0x5E0F||

#pc = 0x000008A4 first
subc GR13 GR4 GR9||
movigl GR10 0xD76E||store16 GR5 GR13 0x0F1
movigh GR10 0x0006|loadu16 GR21 GR13 0x0F1|
addc GR28 GR9 GR2||
nop||storeu16 GR28 GR10 0x017
nop||
nop||
nop||
nop||

#pc = 0x000008D4 first
movc2g GR2||
movigl GR9 0x0575||
movigh GR9 0x29CF||
fsmax GR24 GR26 GR9||

#pc = 0x000008E4 first
ltu GR28 GR15||
nop||
nop||
nop||
nop||
nop||

#pc = 0x000008FC first
movc2g GR5||
movigl GR29 0x0033||
movigh GR29 0x0000||
lei GR29 0x077||
nop||
nop||
nop||
nop||
nop||

#pc = 0x00000920 first
movc2g GR23||
movigl GR20 0xEB86||
movigh GR20 0x47F6||
movigl GR12 0xB849||

#pc = 0x00000930 first
movigh GR12 0x47F5||
xor GR20 GR20 GR12||
movigl GR14 0x0000||store8 GR29 GR20 0x10F
movigh GR14 0x0000|load8 GR19 GR20 0x10F|

#pc = 0x00000948 first
movg2c GR14||
movigl GR17 0x791D||
movigh GR17 0x7BF8||
movigl GR5 0x86A6||

#pc = 0x00000958 first
movigh GR5 0x7BF5||
subc GR14 GR17 GR5||
add GR1 GR5 GR17||
nop||store8 GR1 GR14 0x0E4
nop||
nop||
nop||
nop||

#pc = 0x00000980 first
movc2g GR22||fseinv GR17 GR24
movigl GR17 0x0000||
movigh GR17 0x0000||
chw GR2 GR15||

#pc = 0x00000990 first
movigl GR7 0x0036||
movigh GR7 0x0000||
eqi GR7 0x0da||
nop||
nop||
nop||
nop||
nop||

#pc = 0x000009B0 first
movc2g GR22||
movigl GR7 0xFF52||
movigh GR7 0xFFFF||
movigl GR2 0xDB52||

#pc = 0x000009C0 first
movigh GR2 0x73F2||
gt GR7 GR2||
nop||
nop||
nop||
nop||
nop||

#pc = 0x000009DC first
movc2g GR17||
movigl GR11 0x5EC0||
movigh GR11 0x0003||
movigl BAR1 0x5E98||

#pc = 0x000009EC first
movigh BAR1 0x0003||
movigl MR1 0x0048||
movigh MR1 0x0000||
movigl OFF1 0x0008||

#pc = 0x000009FC first
movigh OFF1 0x0000||
movigl GR15 0x4001||
movigh GR15 0x0000||
movg2c GR15||

#pc = 0x00000A0C first
addi GR3 GR28 0x1bc||
nop||
nop||
nop||
nop||
nop||

#pc = 0x00000A24 first
movc2g GR0||
xor GR22 GR15 GR3||storeo32 GR3 GR11 BAR1
addi GR12 GR22 0x580||storeo32 GR22 GR11 BAR1
nop||
nop||
nop||
nop||
nop||

#pc = 0x00000A4C first
movc2g GR23||
addi GR21 GR12 0x3e6||storeo32 GR12 GR11 BAR1
nop||
nop||
nop||
nop||
nop||

#pc = 0x00000A6C first
movc2g GR12||
bclr GR21 0x00||storeo32 GR21 GR11 BAR1
abs GR13 GR21||storeo32 GR21 GR11 BAR1
movigl GR10 0x4001||storeo32 GR13 GR11 BAR1

#pc = 0x00000A88 first
movigh GR10 0x0000||
movg2c GR10||
addi GR29 GR13 0x6b6||
nop||
nop||
nop||
nop||
nop||

#pc = 0x00000AA8 first
movc2g GR1||
sub GR6 GR29 GR10||storeo32 GR29 GR11 BAR1
nop||
nop||
nop||
nop||
nop||

#pc = 0x00000AC8 first
movc2g GR16||
movigl GR2 0x4001||storeo32 GR6 GR11 BAR1
movigh GR2 0x0000||
movg2c GR2||

#pc = 0x00000ADC first
addic GR7 GR28 0x4ca||
nop||
nop||
nop||
nop||
nop||

#pc = 0x00000AF4 first
movc2g GR18||
movigl GR10 0x5EC0||storeo32 GR7 GR11 BAR1
movigh GR10 0x0003||
movigl GR17 0x84E4|loado32 GR9 GR10 BAR1|

#pc = 0x00000B10 first
movigh GR17 0x122C|loado32 GR9 GR10 BAR1|
movigl GR15 0xC5D4|loado32 GR9 GR10 BAR1|
movigh GR15 0x122A|loado32 GR9 GR10 BAR1|
sub GR21 GR17 GR15|loado32 GR9 GR10 BAR1|

#pc = 0x00000B34 first
xor GR6 GR15 GR17|loado32 GR9 GR10 BAR1|fsabs GR17 GR26
movigl GR17 0x0000|loado32 GR9 GR10 BAR1|store32 GR6 GR21 0x1F6
movigh GR17 0x0000|loado32 GR9 GR10 BAR1|
movigl GR16 0x0002|loado32 GR9 GR10 BAR1|

#pc = 0x00000B54 first
movigh GR16 0x0000||
sl GR12 GR12 GR16||
nop||
nop||
nop||
nop||
nop||

#pc = 0x00000B70 first
movc2g GR12||
gt GR17 GR16||
nop||
nop||
nop||
nop||
nop||

#pc = 0x00000B8C first
movc2g GR7||
movigl GR18 0xFF73||
movigh GR18 0xFFFF||
eqi GR18 0x056||
nop||
nop||
nop||
nop||
nop||

#pc = 0x00000BB0 first
movc2g GR17||
movigl GR29 0x4001||
movigh GR29 0x0000||
movg2c GR29||

#pc = 0x00000BC0 first
addic GR1 GR18 0x6ee||
nop||
nop||
nop||
nop||
nop||

#pc = 0x00000BD8 first
movc2g GR22||
movigl GR24 0x0000||
movigh GR24 0x0000||
movg2c GR24||

#pc = 0x00000BE8 first
movigl GR29 0x872A||
movigh GR29 0x0007||
addic GR2 GR29 0x045||
movigl GR19 0x0000||store8 GR1 GR2 0x0CB

#pc = 0x00000C00 first
movigh GR19 0x0000|load8 GR24 GR2 0x0CB|
movg2c GR19||
movigl GR5 0xBFEB||
movigh GR5 0x0AEA||

#pc = 0x00000C10 first
movigl GR4 0xF457||
movigh GR4 0x0AE5||
subc GR12 GR5 GR4||
max GR4 GR19 GR4||fcvtfs GR16 GR26

#pc = 0x00000C28 first
movigl GR16 0x0000||storeu16 GR4 GR12 0x1f2
movigh GR16 0x0000||
movigl GR20 0x010D||
movigh GR20 0x0000||

#pc = 0x00000C38 first
eqi GR20 0x02b||
nop||
nop||
nop||
nop||
nop||

#pc = 0x00000C50 first
movc2g GR29||
chw GR22 GR16||
movigl GR4 0x50A2||
movigh GR4 0x0006||

#pc = 0x00000C64 first
movigl GR19 0x8780||store16 GR20 GR4 0x04B
movigh GR19 0x0004|load16 GR27 GR4 0x04B|
subc GR9 GR22 GR29||
nop||storeu8 GR9 GR19 0x1fd
nop||
nop||
nop||
nop||

#pc = 0x00000C90 first
movc2g GR6||fcvtus GR0 GR26
movigl GR0 0x0000||
movigh GR0 0x0000||
movigl GR3 0xC84C||

#pc = 0x00000CA0 first
movigh GR3 0x3E12||
movigl GR29 0xC84C||
movigh GR29 0x3E12||
neq GR3 GR29||
nop||
nop||
nop||
nop||
nop||

#pc = 0x00000CC4 first
movc2g GR28||
movigl GR22 0x4000||
movigh GR22 0x0000||
movg2c GR22||

#pc = 0x00000CD4 first
addc GR11 GR3 GR29||
nop||
nop||
nop||
nop||
nop||

#pc = 0x00000CEC first
movc2g GR20||
movigl GR16 0x3DE4||
movigh GR16 0x0005||
movigl GR8 0x24BB||store32 GR22 GR16 0x1AF

#pc = 0x00000D04 first
movigh GR8 0x0001|loadu32 GR18 GR16 0x1AF|
addi GR1 GR22 0x4cf||
nop||store8 GR1 GR8 0x1ED
nop||
nop||
nop||
nop||

#pc = 0x00000D28 first
movc2g GR22||fseisqrt GR25 GR26
movigl GR25 0x0000||
movigh GR25 0x0000||
neq GR1 GR9||
nop||
nop||
nop||
nop||
nop||

#pc = 0x00000D4C first
movc2g GR3||
sub GR6 GR25 GR0||
nop||
nop||
nop||
nop||
nop||

#pc = 0x00000D68 first
movc2g GR2||
eq GR25 GR6||
nop||
nop||
nop||
nop||
nop||

#pc = 0x00000D84 first
movc2g GR15||
movigl GR20 0xE2EE||
movigh GR20 0x0002||
movigl GR22 0xD7C6||store8 GR12 GR20 0x1D5

#pc = 0x00000D9C first
movigh GR22 0x0001|loadu8 GR0 GR20 0x1D5|
min GR29 GR6 GR25||fcvtsu GR23 GR26
movigl GR23 0x0000||storeu8 GR29 GR22 0x0cf
movigh GR23 0x0000||

#pc = 0x00000DB4 first
gt GR11 GR3||
nop||
nop||
nop||
nop||
nop||

#pc = 0x00000DCC first
movc2g GR1||
bclr GR23 0x0f||
movigl GR10 0xFFD4||
movigh GR10 0xFFFF||

#pc = 0x00000DDC first
eqi GR10 0x006||
nop||
nop||
nop||
nop||
nop||

#pc = 0x00000DF4 first
movc2g GR26||
bfextu GR15 GR10 0x04 0x1f||
movigl GR4 0x2084||
movigh GR4 0x0006||

#pc = 0x00000E08 first
movigl GR24 0x5CC0||store8 GR10 GR4 0x129
movigh GR24 0x0002|load8 GR17 GR4 0x129|
movigl BAR0 0x5CE8||
movigh BAR0 0x0002||

#pc = 0x00000E1C first
movigl MR0 0x0038||
movigh MR0 0x0000||
movigl OFF0 0x0008||
movigh OFF0 0x0000||

#pc = 0x00000E2C first
addi GR9 GR26 0x7f4||
nop||
nop||
nop||
nop||
nop||

#pc = 0x00000E44 first
movc2g GR21||
addc GR1 GR9 GR29||storeo16 GR9 GR24 BAR0
nop||
nop||
nop||
nop||
nop||

#pc = 0x00000E64 first
movc2g GR2||
sub GR15 GR16 GR29||storeo16 GR1 GR24 BAR0
nop||
nop||
nop||
nop||
nop||

#pc = 0x00000E84 first
movc2g GR29||
movigl GR25 0x001B||storeo16 GR15 GR24 BAR0
movigh GR25 0x0000||
sra GR8 GR14 GR25||
nop||
nop||
nop||
nop||
nop||

#pc = 0x00000EAC first
movc2g GR16||
subc GR10 GR25 GR18||storeo16 GR8 GR24 BAR0
nop||
nop||
nop||
nop||
nop||

#pc = 0x00000ECC first
movc2g GR12||
abs GR25 GR16||storeo16 GR10 GR24 BAR0
abs GR28 GR25||storeo16 GR25 GR24 BAR0
||storeo16 GR28 GR24 BAR0

#pc = 0x00000EE4 first
movigl GR18 0xC3A0||
movigh GR18 0x30BD||
movigl GR28 0xFFAB||
movigh GR28 0xBC9E||

#pc = 0x00000EF4 first
fsgt GR18 GR28||
nop||
nop||
nop||
nop||
nop||

#pc = 0x00000F0C first
movc2g GR10||
abs GR20 GR22||
testi GR5 0x09||
nop||
nop||
nop||
nop||
nop||

#pc = 0x00000F2C first
movc2g GR27||
movigl GR7 0xF598||
movigh GR7 0x0001||
movigl GR12 0xAC13||store32 GR20 GR7 0x04D

#pc = 0x00000F44 first
movigh GR12 0x0007|loadu32 GR1 GR7 0x04D|
movigl GR13 0x4000||
movigh GR13 0x0000||
movg2c GR13||

#pc = 0x00000F54 first
subc GR22 GR10 GR17||
nop||store8 GR22 GR12 0x1EC
nop||
nop||
nop||
nop||

#pc = 0x00000F74 first
movc2g GR8||fsadd GR14 GR28 GR18
movigl GR6 0x0067||
movigh GR6 0x0000||
lei GR6 0x08b||
nop||
nop||
nop||
nop||
nop||

#pc = 0x00000F98 first
movc2g GR0||
movigl GR10 0x4000||
movigh GR10 0x0000||
movg2c GR10||

#pc = 0x00000FA8 first
addc GR6 GR14 GR6||
nop||
nop||
nop||
nop||
nop||

#pc = 0x00000FC0 first
movc2g GR3||
ge GR10 GR6||
nop||
nop||
nop||
nop||
nop||

#pc = 0x00000FDC first
movc2g GR16||
movigl GR21 0x01E2||
movigh GR21 0x0000||
gei GR21 0x012||
nop||
nop||
nop||
nop||
nop||

#pc = 0x00001000 first
movc2g GR8||
movigl GR11 0xA119||
movigh GR11 0x0005||
movigl GR26 0xA8E9||store8 GR21 GR11 0x16D

#pc = 0x00001018 first
movigh GR26 0x0001|loadu8 GR4 GR11 0x16D|
movigl GR2 0x4001||
movigh GR2 0x0000||
movg2c GR2||

#pc = 0x00001028 first
addc GR0 GR5 GR18||
nop||storeu8 GR0 GR26 0x180
nop||
nop||
nop||
nop||

#pc = 0x00001048 first
movc2g GR5||fcvtfs GR23 GR18
movigl GR23 0x0000||
movigh GR23 0x0000||
sub GR10 GR27 GR9||
nop||
nop||
nop||
nop||
nop||

#pc = 0x0000106C first
movc2g GR5||
eq GR23 GR14||
nop||
nop||
nop||
nop||
nop||

#pc = 0x00001088 first
movc2g GR0||

finish:
movigl GR17 0xBFFF||
movigh GR17 0x8977||
movigl GR15 0x71BA||

#pc = 0x00001098 finish
movigh GR15 0x768B||
and GR28 GR17 GR15||
movigl GR29 0xDBFF||store8 GR23 GR28 0x16F
movigh GR29 0xD1CF|load8 GR10 GR28 0x16F|

#pc = 0x000010B0 finish
movigl GR16 0xFF7C||
movigh GR16 0x2E37||
and GR22 GR29 GR16||
movigl BAR2 0xDB40||

#pc = 0x000010C0 finish
movigh BAR2 0x0007||
movigl MR2 0x0054||
movigh MR2 0x0000||
movigl OFF2 0x000C||

#pc = 0x000010D0 finish
movigh OFF2 0x0000||
bfext GR5 GR23 0x19 0x08||
or GR29 GR5 GR19||storeo32 GR5 GR22 BAR2
movigl GR27 0x4000||storeo32 GR29 GR22 BAR2

#pc = 0x000010E8 finish
movigh GR27 0x0000||
movg2c GR27||
subc GR12 GR5 GR24||
nop||
nop||
nop||
nop||
nop||

#pc = 0x00001108 finish
movc2g GR3||
movigl GR0 0x4001||storeo32 GR12 GR22 BAR2
movigh GR0 0x0000||
movg2c GR0||

#pc = 0x0000111C finish
subc GR20 GR27 GR5||
nop||
nop||
nop||
nop||
nop||

#pc = 0x00001134 finish
movc2g GR11||
xor GR13 GR0 GR2||storeo32 GR20 GR22 BAR2
movigl GR8 0x4001||storeo32 GR13 GR22 BAR2
movigh GR8 0x0000||

#pc = 0x0000114C finish
movg2c GR8||
addi GR24 GR4 0x1f8||
nop||
nop||
nop||
nop||
nop||

#pc = 0x00001168 finish
movc2g GR17||
max GR15 GR8 GR24||storeo32 GR24 GR22 BAR2
||storeo32 GR15 GR22 BAR2
