#Carga de libreria
library(readxl)
library(randomForest)


#carga de la data
data <- read_excel("C:\\Users\\hedua\\Downloads\\base-de-datos-violencia-intrafamiliar-ano-2024_v3.xlsx")

#Seleccionamos las columnas a usar
datar<-data[,c("HEC_TIPAGRE","VIC_SEXO","VIC_EDAD","VIC_ESCOLARIDAD","HEC_DEPTO")]

#Convertimos a factor la columna a predecir
datar$HEC_TIPAGRE<-as.factor(datar$HEC_TIPAGRE)

#Omitimos los valores nulos
datar<-na.omit(datar)

#Plantamos la semilla
set.seed(100)

#Separamso la data para testeo y entreno
datar<-datar[sample(1:nrow(datar)),]
index <- sample(1:nrow(datar), 0.85*nrow(datar))

train<- datar[index,]
test<-datar[-index,]

#Creamos random forest
bosque <- randomForest(HEC_TIPAGRE ~ 
                 VIC_SEXO +
                 VIC_EDAD +
                 VIC_ESCOLARIDAD +
                 HEC_DEPTO , 
                 data = train, 
                 ntree = 200,
                 mtry = 4
                )

# Realizamos las predicciones del random forest
prueba <- predict(bosque,test)


# Matriz de confusión ( # Compara valores reales vs predichos)
matriz <- table(test$HEC_TIPAGRE,prueba)


# Verificamos qué tan precisiucion es el árbol
pre <- sum(diag(matriz))/sum(matriz)
pre

# Creamos un dataframe para predecir valores nuevos
persona <- data.frame( 
          VIC_SEXO = c(2), #2-->mujer,
          VIC_EDAD = c(25), 
         VIC_ESCOLARIDAD  = c(59),  #59---UNiversitario
         HEC_DEPTO = c(9) #9--->Quetzaltenango
          )

# Predicción para la nueva persona
result2<- predict(bosque,persona,type="prob")
result2


#Gráfica del modelo Random Forest
plot(arbol)