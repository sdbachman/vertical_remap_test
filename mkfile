gfortran -c -fdefault-real-8 vertical_remapping.f90
gfortran -c -fdefault-real-8 remap_test.f90
gfortran -fdefault-real-8 -o remap_test remap_test.o vertical_remapping.o
