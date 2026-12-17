(deftemplate odpowiedz
   (slot pytanie (type SYMBOL))
   (slot wartosc (type SYMBOL)))

(deftemplate pytanie-aktywne
   (slot id (type SYMBOL)))

(deftemplate tranzycja-aktywna
   (slot pytanie (type SYMBOL))
   (slot odpowiedz (type SYMBOL)))

(deftemplate rozwiazanie-aktywne
   (slot id (type SYMBOL)))

(defrule start
   (not (odpowiedz))
   =>
   (assert (pytanie-aktywne (id do-you-love-art))))

(defrule pytaj-can-you-draw
   (odpowiedz (pytanie do-you-love-art) (wartosc yes))
   (not (odpowiedz (pytanie can-you-draw)))
   ?stare <- (pytanie-aktywne (id do-you-love-art))
   =>
   (retract ?stare)
   (assert (pytanie-aktywne (id can-you-draw))))

(defrule pytaj-are-you-good-at-size-and-spatial-balance
   (odpowiedz (pytanie can-you-draw) (wartosc yes))
   (not (odpowiedz (pytanie are-you-good-at-size-and-spatial-balance)))
   ?stare <- (pytanie-aktywne (id can-you-draw))
   =>
   (retract ?stare)
   (assert (pytanie-aktywne (id are-you-good-at-size-and-spatial-balance))))

(defrule pytaj-are-you-passionate-about-art-and-graphic-design
   (odpowiedz (pytanie can-you-draw) (wartosc no))
   (not (odpowiedz (pytanie are-you-passionate-about-art-and-graphic-design)))
   ?stare <- (pytanie-aktywne (id can-you-draw))
   =>
   (retract ?stare)
   (assert (pytanie-aktywne (id are-you-passionate-about-art-and-graphic-design))))

(defrule pytaj-do-you-have-a-solid-understanding-of-color-theory
   (odpowiedz (pytanie are-you-good-at-size-and-spatial-balance) (wartosc yes))
   (not (odpowiedz (pytanie do-you-have-a-solid-understanding-of-color-theory)))
   ?stare <- (pytanie-aktywne (id are-you-good-at-size-and-spatial-balance))
   =>
   (retract ?stare)
   (assert (pytanie-aktywne (id do-you-have-a-solid-understanding-of-color-theory))))

(defrule pytaj-do-you-have-a-desire-to-continue-to-grow-and-learn
   (odpowiedz (pytanie do-you-have-a-solid-understanding-of-color-theory) (wartosc no))
   (not (odpowiedz (pytanie do-you-have-a-desire-to-continue-to-grow-and-learn)))
   ?stare <- (pytanie-aktywne (id do-you-have-a-solid-understanding-of-color-theory))
   =>
   (retract ?stare)
   (assert (pytanie-aktywne (id do-you-have-a-desire-to-continue-to-grow-and-learn))))

(defrule pytaj-can-you-visually-translate-z-desire
   (odpowiedz (pytanie do-you-have-a-desire-to-continue-to-grow-and-learn) (wartosc yes))
   (not (odpowiedz (pytanie can-you-visually-translate-a-concept-or-idea)))
   ?stare <- (pytanie-aktywne (id do-you-have-a-desire-to-continue-to-grow-and-learn))
   =>
   (retract ?stare)
   (assert (pytanie-aktywne (id can-you-visually-translate-a-concept-or-idea))))

(defrule pytaj-can-you-visually-translate-z-color
   (odpowiedz (pytanie do-you-have-a-solid-understanding-of-color-theory) (wartosc yes))
   (not (odpowiedz (pytanie can-you-visually-translate-a-concept-or-idea)))
   ?stare <- (pytanie-aktywne (id do-you-have-a-solid-understanding-of-color-theory))
   =>
   (retract ?stare)
   (assert (pytanie-aktywne (id can-you-visually-translate-a-concept-or-idea))))

(defrule pytaj-can-you-take-criticism-z-visually
   (odpowiedz (pytanie can-you-visually-translate-a-concept-or-idea) (wartosc yes))
   (not (odpowiedz (pytanie can-you-take-criticism)))
   ?stare <- (pytanie-aktywne (id can-you-visually-translate-a-concept-or-idea))
   =>
   (retract ?stare)
   (assert (pytanie-aktywne (id can-you-take-criticism))))

(defrule pytaj-are-you-good-at-taking-direction-from-others
   (odpowiedz (pytanie can-you-visually-translate-a-concept-or-idea) (wartosc no))
   (not (odpowiedz (pytanie are-you-good-at-taking-direction-from-others)))
   ?stare <- (pytanie-aktywne (id can-you-visually-translate-a-concept-or-idea))
   =>
   (retract ?stare)
   (assert (pytanie-aktywne (id are-you-good-at-taking-direction-from-others))))

(defrule pytaj-can-you-take-criticism-z-direction
   (odpowiedz (pytanie are-you-good-at-taking-direction-from-others) (wartosc yes))
   (not (odpowiedz (pytanie can-you-take-criticism)))
   ?stare <- (pytanie-aktywne (id are-you-good-at-taking-direction-from-others))
   =>
   (retract ?stare)
   (assert (pytanie-aktywne (id can-you-take-criticism))))

(defrule pytaj-are-you-able-to-be-honest-with-yourself
   (odpowiedz (pytanie can-you-take-criticism) (wartosc no))
   (not (odpowiedz (pytanie are-you-able-to-be-honest-with-yourself)))
   ?stare <- (pytanie-aktywne (id can-you-take-criticism))
   =>
   (retract ?stare)
   (assert (pytanie-aktywne (id are-you-able-to-be-honest-with-yourself))))

(defrule pytaj-do-you-manage-your-time-well
   (odpowiedz (pytanie can-you-take-criticism) (wartosc yes))
   (not (odpowiedz (pytanie do-you-manage-your-time-well)))
   ?stare <- (pytanie-aktywne (id can-you-take-criticism))
   =>
   (retract ?stare)
   (assert (pytanie-aktywne (id do-you-manage-your-time-well))))

(defrule pytaj-can-you-focus-on-a-task-z-honest
   (odpowiedz (pytanie are-you-able-to-be-honest-with-yourself) (wartosc yes))
   (not (odpowiedz (pytanie can-you-focus-on-a-task-with-an-eyetowards-completion)))
   ?stare <- (pytanie-aktywne (id are-you-able-to-be-honest-with-yourself))
   =>
   (retract ?stare)
   (assert (pytanie-aktywne (id can-you-focus-on-a-task-with-an-eyetowards-completion))))

(defrule pytaj-can-you-focus-on-a-task-z-time
   (odpowiedz (pytanie do-you-manage-your-time-well) (wartosc no))
   (not (odpowiedz (pytanie can-you-focus-on-a-task-with-an-eyetowards-completion)))
   ?stare <- (pytanie-aktywne (id do-you-manage-your-time-well))
   =>
   (retract ?stare)
   (assert (pytanie-aktywne (id can-you-focus-on-a-task-with-an-eyetowards-completion))))

(defrule pytaj-do-you-love-a-challenge-z-time
   (odpowiedz (pytanie do-you-manage-your-time-well) (wartosc yes))
   (not (odpowiedz (pytanie do-you-love-a-challenge)))
   ?stare <- (pytanie-aktywne (id do-you-manage-your-time-well))
   =>
   (retract ?stare)
   (assert (pytanie-aktywne (id do-you-love-a-challenge))))

(defrule pytaj-do-you-love-a-challenge-z-focus
   (odpowiedz (pytanie can-you-focus-on-a-task-with-an-eyetowards-completion) (wartosc yes))
   (not (odpowiedz (pytanie do-you-love-a-challenge)))
   ?stare <- (pytanie-aktywne (id can-you-focus-on-a-task-with-an-eyetowards-completion))
   =>
   (retract ?stare)
   (assert (pytanie-aktywne (id do-you-love-a-challenge))))

(defrule pytaj-are-you-persistent-z-focus
   (odpowiedz (pytanie can-you-focus-on-a-task-with-an-eyetowards-completion) (wartosc no))
   (not (odpowiedz (pytanie are-you-persistent)))
   ?stare <- (pytanie-aktywne (id can-you-focus-on-a-task-with-an-eyetowards-completion))
   =>
   (retract ?stare)
   (assert (pytanie-aktywne (id are-you-persistent))))

(defrule pytaj-are-you-persistent-z-challenge
   (odpowiedz (pytanie do-you-love-a-challenge) (wartosc no))
   (not (odpowiedz (pytanie are-you-persistent)))
   ?stare <- (pytanie-aktywne (id do-you-love-a-challenge))
   =>
   (retract ?stare)
   (assert (pytanie-aktywne (id are-you-persistent))))

(defrule pytaj-are-you-good-with-people-2
   (odpowiedz (pytanie are-you-persistent) (wartosc yes))
   (not (odpowiedz (pytanie are-you-good-with-people-2)))
   ?stare <- (pytanie-aktywne (id are-you-persistent))
   =>
   (retract ?stare)
   (assert (pytanie-aktywne (id are-you-good-with-people-2))))

(defrule pytaj-do-you-even-like-people
   (odpowiedz (pytanie are-you-good-with-people-2) (wartosc no))
   (not (odpowiedz (pytanie do-you-even-like-people)))
   ?stare <- (pytanie-aktywne (id are-you-good-with-people-2))
   =>
   (retract ?stare)
   (assert (pytanie-aktywne (id do-you-even-like-people))))

(defrule pytaj-do-you-notice-graphic-design-z-like
   (odpowiedz (pytanie do-you-even-like-people) (wartosc yes))
   (not (odpowiedz (pytanie do-you-notice-graphic-design-in-everyday-life)))
   ?stare <- (pytanie-aktywne (id do-you-even-like-people))
   =>
   (retract ?stare)
   (assert (pytanie-aktywne (id do-you-notice-graphic-design-in-everyday-life))))

(defrule pytaj-do-you-notice-graphic-design-z-people
   (odpowiedz (pytanie are-you-good-with-people-2) (wartosc yes))
   (not (odpowiedz (pytanie do-you-notice-graphic-design-in-everyday-life)))
   ?stare <- (pytanie-aktywne (id are-you-good-with-people-2))
   =>
   (retract ?stare)
   (assert (pytanie-aktywne (id do-you-notice-graphic-design-in-everyday-life))))

(defrule tranzycja-do-you-love-art-yes
   (odpowiedz (pytanie do-you-love-art) (wartosc yes))
   (not (tranzycja-aktywna (pytanie do-you-love-art) (odpowiedz yes)))
   =>
   (assert (tranzycja-aktywna (pytanie do-you-love-art) (odpowiedz yes))))

(defrule tranzycja-do-you-love-art-no
   (odpowiedz (pytanie do-you-love-art) (wartosc no))
   (not (tranzycja-aktywna (pytanie do-you-love-art) (odpowiedz no)))
   =>
   (assert (tranzycja-aktywna (pytanie do-you-love-art) (odpowiedz no))))

(defrule tranzycja-can-you-draw-yes
   (odpowiedz (pytanie can-you-draw) (wartosc yes))
   (not (tranzycja-aktywna (pytanie can-you-draw) (odpowiedz yes)))
   =>
   (assert (tranzycja-aktywna (pytanie can-you-draw) (odpowiedz yes))))

(defrule tranzycja-can-you-draw-no
   (odpowiedz (pytanie can-you-draw) (wartosc no))
   (not (tranzycja-aktywna (pytanie can-you-draw) (odpowiedz no)))
   =>
   (assert (tranzycja-aktywna (pytanie can-you-draw) (odpowiedz no))))

(defrule tranzycja-are-you-good-at-size-and-spatial-balance-yes
   (odpowiedz (pytanie are-you-good-at-size-and-spatial-balance) (wartosc yes))
   (not (tranzycja-aktywna (pytanie are-you-good-at-size-and-spatial-balance) (odpowiedz yes)))
   =>
   (assert (tranzycja-aktywna (pytanie are-you-good-at-size-and-spatial-balance) (odpowiedz yes))))

(defrule tranzycja-are-you-good-at-size-and-spatial-balance-no
   (odpowiedz (pytanie are-you-good-at-size-and-spatial-balance) (wartosc no))
   (not (tranzycja-aktywna (pytanie are-you-good-at-size-and-spatial-balance) (odpowiedz no)))
   =>
   (assert (tranzycja-aktywna (pytanie are-you-good-at-size-and-spatial-balance) (odpowiedz no))))

(defrule tranzycja-do-you-have-a-solid-understanding-of-color-theory-yes
   (odpowiedz (pytanie do-you-have-a-solid-understanding-of-color-theory) (wartosc yes))
   (not (tranzycja-aktywna (pytanie do-you-have-a-solid-understanding-of-color-theory) (odpowiedz yes)))
   =>
   (assert (tranzycja-aktywna (pytanie do-you-have-a-solid-understanding-of-color-theory) (odpowiedz yes))))

(defrule tranzycja-do-you-have-a-solid-understanding-of-color-theory-no
   (odpowiedz (pytanie do-you-have-a-solid-understanding-of-color-theory) (wartosc no))
   (not (tranzycja-aktywna (pytanie do-you-have-a-solid-understanding-of-color-theory) (odpowiedz no)))
   =>
   (assert (tranzycja-aktywna (pytanie do-you-have-a-solid-understanding-of-color-theory) (odpowiedz no))))

(defrule tranzycja-do-you-have-a-desire-to-continue-to-grow-and-learn-yes
   (odpowiedz (pytanie do-you-have-a-desire-to-continue-to-grow-and-learn) (wartosc yes))
   (not (tranzycja-aktywna (pytanie do-you-have-a-desire-to-continue-to-grow-and-learn) (odpowiedz yes)))
   =>
   (assert (tranzycja-aktywna (pytanie do-you-have-a-desire-to-continue-to-grow-and-learn) (odpowiedz yes))))

(defrule tranzycja-do-you-have-a-desire-to-continue-to-grow-and-learn-no
   (odpowiedz (pytanie do-you-have-a-desire-to-continue-to-grow-and-learn) (wartosc no))
   (not (tranzycja-aktywna (pytanie do-you-have-a-desire-to-continue-to-grow-and-learn) (odpowiedz no)))
   =>
   (assert (tranzycja-aktywna (pytanie do-you-have-a-desire-to-continue-to-grow-and-learn) (odpowiedz no))))

(defrule tranzycja-are-you-passionate-about-art-and-graphic-design-yes
   (odpowiedz (pytanie are-you-passionate-about-art-and-graphic-design) (wartosc yes))
   (not (tranzycja-aktywna (pytanie are-you-passionate-about-art-and-graphic-design) (odpowiedz yes)))
   =>
   (assert (tranzycja-aktywna (pytanie are-you-passionate-about-art-and-graphic-design) (odpowiedz yes))))

(defrule tranzycja-are-you-passionate-about-art-and-graphic-design-no
   (odpowiedz (pytanie are-you-passionate-about-art-and-graphic-design) (wartosc no))
   (not (tranzycja-aktywna (pytanie are-you-passionate-about-art-and-graphic-design) (odpowiedz no)))
   =>
   (assert (tranzycja-aktywna (pytanie are-you-passionate-about-art-and-graphic-design) (odpowiedz no))))

(defrule tranzycja-can-you-visually-translate-a-concept-or-idea-yes
   (odpowiedz (pytanie can-you-visually-translate-a-concept-or-idea) (wartosc yes))
   (not (tranzycja-aktywna (pytanie can-you-visually-translate-a-concept-or-idea) (odpowiedz yes)))
   =>
   (assert (tranzycja-aktywna (pytanie can-you-visually-translate-a-concept-or-idea) (odpowiedz yes))))

(defrule tranzycja-can-you-visually-translate-a-concept-or-idea-no
   (odpowiedz (pytanie can-you-visually-translate-a-concept-or-idea) (wartosc no))
   (not (tranzycja-aktywna (pytanie can-you-visually-translate-a-concept-or-idea) (odpowiedz no)))
   =>
   (assert (tranzycja-aktywna (pytanie can-you-visually-translate-a-concept-or-idea) (odpowiedz no))))

(defrule tranzycja-are-you-creative-yes
   (odpowiedz (pytanie are-you-creative) (wartosc yes))
   (not (tranzycja-aktywna (pytanie are-you-creative) (odpowiedz yes)))
   =>
   (assert (tranzycja-aktywna (pytanie are-you-creative) (odpowiedz yes))))

(defrule tranzycja-are-you-creative-no
   (odpowiedz (pytanie are-you-creative) (wartosc no))
   (not (tranzycja-aktywna (pytanie are-you-creative) (odpowiedz no)))
   =>
   (assert (tranzycja-aktywna (pytanie are-you-creative) (odpowiedz no))))

(defrule tranzycja-are-you-good-with-people-1-yes
   (odpowiedz (pytanie are-you-good-with-people-1) (wartosc yes))
   (not (tranzycja-aktywna (pytanie are-you-good-with-people-1) (odpowiedz yes)))
   =>
   (assert (tranzycja-aktywna (pytanie are-you-good-with-people-1) (odpowiedz yes))))

(defrule tranzycja-are-you-good-with-people-1-no
   (odpowiedz (pytanie are-you-good-with-people-1) (wartosc no))
   (not (tranzycja-aktywna (pytanie are-you-good-with-people-1) (odpowiedz no)))
   =>
   (assert (tranzycja-aktywna (pytanie are-you-good-with-people-1) (odpowiedz no))))

(defrule tranzycja-are-you-good-at-taking-direction-from-others-yes
   (odpowiedz (pytanie are-you-good-at-taking-direction-from-others) (wartosc yes))
   (not (tranzycja-aktywna (pytanie are-you-good-at-taking-direction-from-others) (odpowiedz yes)))
   =>
   (assert (tranzycja-aktywna (pytanie are-you-good-at-taking-direction-from-others) (odpowiedz yes))))

(defrule tranzycja-are-you-good-at-taking-direction-from-others-no
   (odpowiedz (pytanie are-you-good-at-taking-direction-from-others) (wartosc no))
   (not (tranzycja-aktywna (pytanie are-you-good-at-taking-direction-from-others) (odpowiedz no)))
   =>
   (assert (tranzycja-aktywna (pytanie are-you-good-at-taking-direction-from-others) (odpowiedz no))))

(defrule tranzycja-can-you-take-criticism-yes
   (odpowiedz (pytanie can-you-take-criticism) (wartosc yes))
   (not (tranzycja-aktywna (pytanie can-you-take-criticism) (odpowiedz yes)))
   =>
   (assert (tranzycja-aktywna (pytanie can-you-take-criticism) (odpowiedz yes))))

(defrule tranzycja-can-you-take-criticism-no
   (odpowiedz (pytanie can-you-take-criticism) (wartosc no))
   (not (tranzycja-aktywna (pytanie can-you-take-criticism) (odpowiedz no)))
   =>
   (assert (tranzycja-aktywna (pytanie can-you-take-criticism) (odpowiedz no))))

(defrule tranzycja-do-you-manage-your-time-well-yes
   (odpowiedz (pytanie do-you-manage-your-time-well) (wartosc yes))
   (not (tranzycja-aktywna (pytanie do-you-manage-your-time-well) (odpowiedz yes)))
   =>
   (assert (tranzycja-aktywna (pytanie do-you-manage-your-time-well) (odpowiedz yes))))

(defrule tranzycja-do-you-manage-your-time-well-no
   (odpowiedz (pytanie do-you-manage-your-time-well) (wartosc no))
   (not (tranzycja-aktywna (pytanie do-you-manage-your-time-well) (odpowiedz no)))
   =>
   (assert (tranzycja-aktywna (pytanie do-you-manage-your-time-well) (odpowiedz no))))

(defrule tranzycja-are-you-able-to-be-honest-with-yourself-yes
   (odpowiedz (pytanie are-you-able-to-be-honest-with-yourself) (wartosc yes))
   (not (tranzycja-aktywna (pytanie are-you-able-to-be-honest-with-yourself) (odpowiedz yes)))
   =>
   (assert (tranzycja-aktywna (pytanie are-you-able-to-be-honest-with-yourself) (odpowiedz yes))))

(defrule tranzycja-are-you-able-to-be-honest-with-yourself-no
   (odpowiedz (pytanie are-you-able-to-be-honest-with-yourself) (wartosc no))
   (not (tranzycja-aktywna (pytanie are-you-able-to-be-honest-with-yourself) (odpowiedz no)))
   =>
   (assert (tranzycja-aktywna (pytanie are-you-able-to-be-honest-with-yourself) (odpowiedz no))))

(defrule tranzycja-can-you-focus-on-a-task-with-an-eyetowards-completion-yes
   (odpowiedz (pytanie can-you-focus-on-a-task-with-an-eyetowards-completion) (wartosc yes))
   (not (tranzycja-aktywna (pytanie can-you-focus-on-a-task-with-an-eyetowards-completion) (odpowiedz yes)))
   =>
   (assert (tranzycja-aktywna (pytanie can-you-focus-on-a-task-with-an-eyetowards-completion) (odpowiedz yes))))

(defrule tranzycja-can-you-focus-on-a-task-with-an-eyetowards-completion-no
   (odpowiedz (pytanie can-you-focus-on-a-task-with-an-eyetowards-completion) (wartosc no))
   (not (tranzycja-aktywna (pytanie can-you-focus-on-a-task-with-an-eyetowards-completion) (odpowiedz no)))
   =>
   (assert (tranzycja-aktywna (pytanie can-you-focus-on-a-task-with-an-eyetowards-completion) (odpowiedz no))))

(defrule tranzycja-do-you-love-a-challenge-yes
   (odpowiedz (pytanie do-you-love-a-challenge) (wartosc yes))
   (not (tranzycja-aktywna (pytanie do-you-love-a-challenge) (odpowiedz yes)))
   =>
   (assert (tranzycja-aktywna (pytanie do-you-love-a-challenge) (odpowiedz yes))))

(defrule tranzycja-do-you-love-a-challenge-no
   (odpowiedz (pytanie do-you-love-a-challenge) (wartosc no))
   (not (tranzycja-aktywna (pytanie do-you-love-a-challenge) (odpowiedz no)))
   =>
   (assert (tranzycja-aktywna (pytanie do-you-love-a-challenge) (odpowiedz no))))

(defrule tranzycja-are-you-persistent-yes
   (odpowiedz (pytanie are-you-persistent) (wartosc yes))
   (not (tranzycja-aktywna (pytanie are-you-persistent) (odpowiedz yes)))
   =>
   (assert (tranzycja-aktywna (pytanie are-you-persistent) (odpowiedz yes))))

(defrule tranzycja-are-you-persistent-no
   (odpowiedz (pytanie are-you-persistent) (wartosc no))
   (not (tranzycja-aktywna (pytanie are-you-persistent) (odpowiedz no)))
   =>
   (assert (tranzycja-aktywna (pytanie are-you-persistent) (odpowiedz no))))

(defrule tranzycja-are-you-good-with-people-2-yes
   (odpowiedz (pytanie are-you-good-with-people-2) (wartosc yes))
   (not (tranzycja-aktywna (pytanie are-you-good-with-people-2) (odpowiedz yes)))
   =>
   (assert (tranzycja-aktywna (pytanie are-you-good-with-people-2) (odpowiedz yes))))

(defrule tranzycja-are-you-good-with-people-2-no
   (odpowiedz (pytanie are-you-good-with-people-2) (wartosc no))
   (not (tranzycja-aktywna (pytanie are-you-good-with-people-2) (odpowiedz no)))
   =>
   (assert (tranzycja-aktywna (pytanie are-you-good-with-people-2) (odpowiedz no))))

(defrule tranzycja-do-you-even-like-people-yes
   (odpowiedz (pytanie do-you-even-like-people) (wartosc yes))
   (not (tranzycja-aktywna (pytanie do-you-even-like-people) (odpowiedz yes)))
   =>
   (assert (tranzycja-aktywna (pytanie do-you-even-like-people) (odpowiedz yes))))

(defrule tranzycja-do-you-even-like-people-no
   (odpowiedz (pytanie do-you-even-like-people) (wartosc no))
   (not (tranzycja-aktywna (pytanie do-you-even-like-people) (odpowiedz no)))
   =>
   (assert (tranzycja-aktywna (pytanie do-you-even-like-people) (odpowiedz no))))

(defrule tranzycja-do-you-notice-graphic-design-in-everyday-life-yes
   (odpowiedz (pytanie do-you-notice-graphic-design-in-everyday-life) (wartosc yes))
   (not (tranzycja-aktywna (pytanie do-you-notice-graphic-design-in-everyday-life) (odpowiedz yes)))
   =>
   (assert (tranzycja-aktywna (pytanie do-you-notice-graphic-design-in-everyday-life) (odpowiedz yes))))

(defrule tranzycja-do-you-notice-graphic-design-in-everyday-life-no
   (odpowiedz (pytanie do-you-notice-graphic-design-in-everyday-life) (wartosc no))
   (not (tranzycja-aktywna (pytanie do-you-notice-graphic-design-in-everyday-life) (odpowiedz no)))
   =>
   (assert (tranzycja-aktywna (pytanie do-you-notice-graphic-design-in-everyday-life) (odpowiedz no))))

(defrule rozwiazanie-fine-arts
   (odpowiedz (pytanie are-you-good-at-size-and-spatial-balance) (wartosc no))
   ?stare <- (pytanie-aktywne (id are-you-good-at-size-and-spatial-balance))
   =>
   (retract ?stare)
   (assert (rozwiazanie-aktywne (id leaf-maybe-a-career-in-fine-arts))))

(defrule rozwiazanie-this-is-not-the-career-dreads
   (odpowiedz (pytanie are-you-passionate-about-art-and-graphic-design) (wartosc no))
   ?stare <- (pytanie-aktywne (id are-you-passionate-about-art-and-graphic-design))
   =>
   (retract ?stare)
   (assert (rozwiazanie-aktywne (id leaf-this-is-not-the-career-for-you))))

(defrule rozwiazanie-cafeteria-twingie
   (odpowiedz (pytanie are-you-creative) (wartosc no))
   ?stare <- (pytanie-aktywne (id are-you-creative))
   =>
   (retract ?stare)
   (assert (rozwiazanie-aktywne (id leaf-you-should-just-go-to-the-cafeteria))))

(defrule rozwiazanie-cafeteria-ho-ho
   (odpowiedz (pytanie do-you-have-a-desire-to-continue-to-grow-and-learn) (wartosc no))
   ?stare <- (pytanie-aktywne (id do-you-have-a-desire-to-continue-to-grow-and-learn))
   =>
   (retract ?stare)
   (assert (rozwiazanie-aktywne (id leaf-this-might-be-a-good-point-to-head-to-the-cafeteria))))

(defrule rozwiazanie-creative-manager
   (odpowiedz (pytanie are-you-good-with-people-1) (wartosc yes))
   ?stare <- (pytanie-aktywne (id are-you-good-with-people-1))
   =>
   (retract ?stare)
   (assert (rozwiazanie-aktywne (id leaf-you-might-be-cut-out-to-be-a-creative-manager))))

(defrule rozwiazanie-hostess
   (odpowiedz (pytanie are-you-good-with-people-1) (wartosc no))
   ?stare <- (pytanie-aktywne (id are-you-good-with-people-1))
   =>
   (retract ?stare)
   (assert (rozwiazanie-aktywne (id leaf-i-hear-there-is-a-sale-on-hostess-products))))

(defrule rozwiazanie-cafeteria-nice-treat
   (odpowiedz (pytanie are-you-good-at-taking-direction-from-others) (wartosc no))
   ?stare <- (pytanie-aktywne (id are-you-good-at-taking-direction-from-others))
   =>
   (retract ?stare)
   (assert (rozwiazanie-aktywne (id leaf-i-might-say-go-to-the-cafeteria))))

(defrule rozwiazanie-shrink
   (odpowiedz (pytanie are-you-able-to-be-honest-with-yourself) (wartosc no))
   ?stare <- (pytanie-aktywne (id are-you-able-to-be-honest-with-yourself))
   =>
   (retract ?stare)
   (assert (rozwiazanie-aktywne (id leaf-you-need-to-see-a-shrink))))

(defrule rozwiazanie-not-a-career
   (odpowiedz (pytanie are-you-persistent) (wartosc no))
   ?stare <- (pytanie-aktywne (id are-you-persistent))
   =>
   (retract ?stare)
   (assert (rozwiazanie-aktywne (id leaf-this-is-not-a-career-for-you))))

(defrule rozwiazanie-cakey-treat
   (odpowiedz (pytanie do-you-even-like-people) (wartosc no))
   ?stare <- (pytanie-aktywne (id do-you-even-like-people))
   =>
   (retract ?stare)
   (assert (rozwiazanie-aktywne (id leaf-you-might-have-issues))))

(defrule rozwiazanie-graphic-designer-z-challenge
   (odpowiedz (pytanie do-you-love-a-challenge) (wartosc yes))
   ?stare <- (pytanie-aktywne (id do-you-love-a-challenge))
   =>
   (retract ?stare)
   (assert (rozwiazanie-aktywne (id leaf-then-you-too-can-be-a-graphic-designer))))

(defrule rozwiazanie-graphic-designer-z-notice-yes
   (odpowiedz (pytanie do-you-notice-graphic-design-in-everyday-life) (wartosc yes))
   ?stare <- (pytanie-aktywne (id do-you-notice-graphic-design-in-everyday-life))
   =>
   (retract ?stare)
   (assert (rozwiazanie-aktywne (id leaf-then-you-too-can-be-a-graphic-designer))))

(defrule rozwiazanie-graphic-designer-z-notice-no
   (odpowiedz (pytanie do-you-notice-graphic-design-in-everyday-life) (wartosc no))
   ?stare <- (pytanie-aktywne (id do-you-notice-graphic-design-in-everyday-life))
   =>
   (retract ?stare)
   (assert (rozwiazanie-aktywne (id leaf-then-you-too-can-be-a-graphic-designer))))
(defrule rozwiazanie-fine-arts
   (odpowiedz (pytanie are-you-good-at-size-and-spatial-balance) (wartosc no))
   ?stare <- (pytanie-aktywne (id are-you-good-at-size-and-spatial-balance))
   =>
   (retract ?stare)
   (assert (rozwiazanie-aktywne (id leaf-maybe-a-career-in-fine-arts))))

(defrule rozwiazanie-this-is-not-the-career-dreads
   (odpowiedz (pytanie are-you-passionate-about-art-and-graphic-design) (wartosc no))
   ?stare <- (pytanie-aktywne (id are-you-passionate-about-art-and-graphic-design))
   =>
   (retract ?stare)
   (assert (rozwiazanie-aktywne (id leaf-this-is-not-the-career-for-you))))

(defrule rozwiazanie-cafeteria-twingie
   (odpowiedz (pytanie are-you-creative) (wartosc no))
   ?stare <- (pytanie-aktywne (id are-you-creative))
   =>
   (retract ?stare)
   (assert (rozwiazanie-aktywne (id leaf-you-should-just-go-to-the-cafeteria))))

(defrule rozwiazanie-cafeteria-ho-ho
   (odpowiedz (pytanie do-you-have-a-desire-to-continue-to-grow-and-learn) (wartosc no))
   ?stare <- (pytanie-aktywne (id do-you-have-a-desire-to-continue-to-grow-and-learn))
   =>
   (retract ?stare)
   (assert (rozwiazanie-aktywne (id leaf-this-might-be-a-good-point-to-head-to-the-cafeteria))))

(defrule rozwiazanie-creative-manager
   (odpowiedz (pytanie are-you-good-with-people-1) (wartosc yes))
   ?stare <- (pytanie-aktywne (id are-you-good-with-people-1))
   =>
   (retract ?stare)
   (assert (rozwiazanie-aktywne (id leaf-you-might-be-cut-out-to-be-a-creative-manager))))

(defrule rozwiazanie-hostess
   (odpowiedz (pytanie are-you-good-with-people-1) (wartosc no))
   ?stare <- (pytanie-aktywne (id are-you-good-with-people-1))
   =>
   (retract ?stare)
   (assert (rozwiazanie-aktywne (id leaf-i-hear-there-is-a-sale-on-hostess-products))))

(defrule rozwiazanie-cafeteria-nice-treat
   (odpowiedz (pytanie are-you-good-at-taking-direction-from-others) (wartosc no))
   ?stare <- (pytanie-aktywne (id are-you-good-at-taking-direction-from-others))
   =>
   (retract ?stare)
   (assert (rozwiazanie-aktywne (id leaf-i-might-say-go-to-the-cafeteria))))

(defrule rozwiazanie-shrink
   (odpowiedz (pytanie are-you-able-to-be-honest-with-yourself) (wartosc no))
   ?stare <- (pytanie-aktywne (id are-you-able-to-be-honest-with-yourself))
   =>
   (retract ?stare)
   (assert (rozwiazanie-aktywne (id leaf-you-need-to-see-a-shrink))))

(defrule rozwiazanie-not-a-career
   (odpowiedz (pytanie are-you-persistent) (wartosc no))
   ?stare <- (pytanie-aktywne (id are-you-persistent))
   =>
   (retract ?stare)
   (assert (rozwiazanie-aktywne (id leaf-this-is-not-a-career-for-you))))

(defrule rozwiazanie-cakey-treat
   (odpowiedz (pytanie do-you-even-like-people) (wartosc no))
   ?stare <- (pytanie-aktywne (id do-you-even-like-people))
   =>
   (retract ?stare)
   (assert (rozwiazanie-aktywne (id leaf-you-might-have-issues))))

(defrule rozwiazanie-graphic-designer-z-challenge
   (odpowiedz (pytanie do-you-love-a-challenge) (wartosc yes))
   ?stare <- (pytanie-aktywne (id do-you-love-a-challenge))
   =>
   (retract ?stare)
   (assert (rozwiazanie-aktywne (id leaf-then-you-too-can-be-a-graphic-designer))))

(defrule rozwiazanie-graphic-designer-z-notice-yes
   (odpowiedz (pytanie do-you-notice-graphic-design-in-everyday-life) (wartosc yes))
   ?stare <- (pytanie-aktywne (id do-you-notice-graphic-design-in-everyday-life))
   =>
   (retract ?stare)
   (assert (rozwiazanie-aktywne (id leaf-then-you-too-can-be-a-graphic-designer))))

(defrule rozwiazanie-graphic-designer-z-notice-no
   (odpowiedz (pytanie do-you-notice-graphic-design-in-everyday-life) (wartosc no))
   ?stare <- (pytanie-aktywne (id do-you-notice-graphic-design-in-everyday-life))
   =>
   (retract ?stare)
   (assert (rozwiazanie-aktywne (id leaf-then-you-too-can-be-a-graphic-designer))))