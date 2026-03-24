(define (domain bookWorld)
  (:requirements :strips :typing)
  
  (:types
    robot
    book
    location
  )

  (:predicates
    (Robot_At ?r - robot ?l - location)
    (Book_At ?b - book ?l - location)
    (Empty_Basket ?r - robot)
    (In_Basket ?b - book)
  )

  (:action move
    :parameters (?r - robot ?from - location ?to - location)
    :precondition (and
      (Robot_At ?r ?from)
    )
    :effect (and
      (not (Robot_At ?r ?from))
      (Robot_At ?r ?to)
    )
  )

  (:action pick
    :parameters (?b - book ?r - robot ?loc - location)
    :precondition (and
      (Book_At ?b ?loc)
      (Robot_At ?r ?loc)
      (Empty_Basket ?r)
    )
    :effect (and
      (In_Basket ?b)
      (not (Book_At ?b ?loc))
      (not (Empty_Basket ?r))
    )
  )

  (:action place
    :parameters (?b - book ?r - robot ?loc - location)
    :precondition (and
      (In_Basket ?b)
      (Robot_At ?r ?loc)
    )
    :effect (and
      (Book_At ?b ?loc)
      (Empty_Basket ?r)
      (not (In_Basket ?b))
    )
  )
)

