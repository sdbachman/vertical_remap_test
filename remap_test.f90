      PROGRAM remap_test

      use vertical_remapping

      IMPLICIT NONE

      ! Declare an integer array named 'data_array' with 50 elements
      integer, parameter :: N_src = 50
      integer, parameter :: N_tgt = 80

      real, DIMENSION(N_src) :: t_src, H_src
      real, DIMENSION(N_tgt) :: t_tgt, H_tgt

      INTEGER :: i
      real :: H_tot_src, H_tot_tgt, fac
      real :: integrated_src, integrated_tgt

      ! Initialize the src data and thicknesses using random numbers
      H_tot_src = 0.0
      integrated_src = 0
      DO i = 1, N_src
         call random_number(t_src(i))
         call random_number(H_src(i))
         H_tot_src = H_tot_src + H_src(i)
      END DO

      H_tot_tgt = 0.0
      DO i = 1, N_tgt
         call random_number(H_tgt(i))
         H_tot_tgt = H_tot_tgt + H_tgt(i)
      END DO

      ! Normalize H_src so that H_src = H_tgt
      fac = H_tot_tgt / H_tot_src
      DO i = 1, N_src
         H_src(i) = H_src(i) * fac
         integrated_src = integrated_src + t_src(i)*H_src(i)
      END DO

      call remap_src_to_grid(N_src, H_src, t_src, N_tgt, H_tgt, t_tgt)
      integrated_tgt = 0
      DO i = 1, N_tgt
         integrated_tgt = integrated_tgt + t_tgt(i)*H_tgt(i)
      END DO

      print *, "Total src: ", integrated_src
      print *, "Total tgt: ", integrated_tgt

      END PROGRAM remap_test
