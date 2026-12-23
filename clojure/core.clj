(ns demo.core)

(def people
  [{:name "Aiko" :age 28} {:name "Ben" :age 35} {:name "Chie" :age 41}])

(->> people
     (filter #(> (:age %) 30))
     (map :name)
     (clojure.string/join ", ")
     (println "30歳超:"))

(println (reduce + (range 1 11)))
