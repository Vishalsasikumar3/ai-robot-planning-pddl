(define (problem test_bookWorld)
  (:domain bookWorld)

  (:objects
    r1 - robot
    l1 l2 - location
    b1 - book
  )

  (:init
    (Robot_At r1 l1)
    (Book_At b1 l1)
    (Empty_Basket r1)
  )

  (:goal
    (and
      (Book_At b1 l2)
      (Robot_At r1 l2)
      (Empty_Basket r1)
    )
  )
)

