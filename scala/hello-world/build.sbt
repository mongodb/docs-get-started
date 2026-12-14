ThisBuild / scalaVersion := "3.10.1"

libraryDependencies += "org.mongodb.scala" %% "mongo-scala-driver" % "5.17.0"

scalacOptions ++= Seq("-release", "17")
