#include <hip/hip_runtime_api.h>
#include <cstdio>
int main(){int b=0,m=0;hipError_t e=hipDeviceGetAttribute(&b,hipDeviceAttributeMaxSharedMemoryPerBlock,0);hipError_t f=hipDeviceGetAttribute(&m,hipDeviceAttributeMaxSharedMemoryPerMultiprocessor,0);std::printf("{\"block_bytes\":%d,\"multiprocessor_bytes\":%d,\"hip_error\":%d,\"hip_error_multiprocessor\":%d}\n",b,m,int(e),int(f));return int(e)||int(f);}
