(define (problem cafeWorld-problem)
  (:domain cafeWorld)

  (:objects
    r1 - robot
    f1 - food
    table counter - location
  )

  (:init
    (At_Robot r1 counter)
    (At_Food f1 counter)
    (Holding_None r1)
  )

  (:goal
    (and
      (At_Food f1 table)
      (Holding_None r1)
    )
  )
)
