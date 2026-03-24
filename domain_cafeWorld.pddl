(define (domain cafeWorld)
  (:requirements :strips :typing)

  (:types
    robot
    food
    location
  )

  (:predicates
    (At_Robot ?r - robot ?l - location)
    (At_Food ?f - food ?l - location)
    (Holding_None ?r - robot)
    (Holding ?r - robot ?f - food)
  )

  ;; Move the robot between any two locations
  (:action move
    :parameters (?r - robot ?from - location ?to - location)
    :precondition (and
      (At_Robot ?r ?from)
    )
    :effect (and
      (not (At_Robot ?r ?from))
      (At_Robot ?r ?to)
    )
  )

  ;; Pick up a food item from a location
  (:action pick_food
    :parameters (?r - robot ?f - food ?loc - location)
    :precondition (and
      (At_Robot ?r ?loc)
      (At_Food ?f ?loc)
      (Holding_None ?r)
    )
    :effect (and
      (not (At_Food ?f ?loc))
      (not (Holding_None ?r))
      (Holding ?r ?f)
    )
  )

  ;; Place a food item at a location
  (:action place_food
    :parameters (?r - robot ?f - food ?loc - location)
    :precondition (and
      (At_Robot ?r ?loc)
      (Holding ?r ?f)
    )
    :effect (and
      (At_Food ?f ?loc)
      (Holding_None ?r)
      (not (Holding ?r ?f))
    )
  )
)

