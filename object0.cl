//#pragma OPENCL EXTENSION cl_khr_byte_addressable_store : enable
__kernel void poc(__global int *out) {
	__asm volatile(
       "li x1, 0x3c23d70a \n" // 0.01
       "vmv.v.x v1, x1      \n"
       "vfexp v1, v1 \n"

       // set address
       "mv x1, %0           \n"
       "vmv.v.x v2, x1      \n"
       "vid.v v3            \n"
       "vsll.vi v3, v3, 2   \n"
       "vadd.vv v2, v2, v3  \n"
       "vsw12.v v1, 0(v2)      \n"
               : 
               : "r"(out) 
               : "x1", "v1", "v2", "v3"
               );
    //*(__global int*)out = c[1];
}