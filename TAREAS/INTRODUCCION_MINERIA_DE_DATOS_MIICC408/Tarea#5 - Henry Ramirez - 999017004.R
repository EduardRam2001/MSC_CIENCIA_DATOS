#Carga de libreria
library(readxl)
library(rpart)
library(rpart.plot)


#carda de data
data <- read_excel("C:\\Users\\hedua\\Downloads\\base-de-datos-violencia-intrafamiliar-ano-2024_v3.xlsx")


#Tipo de agresion donde es Psicológico(2122)o no
data$tipo_agresion = ifelse(data$HEC_TIPAGRE == 2122, 1, 0)

#Arbol de desicion
arbol <- rpart(tipo_agresion ~ 
                 VIC_SEXO +
                 VIC_EDAD +
                 VIC_ESCOLARIDAD+
                 INST_DONDE_DENUNCIO, 
               data = data, method = 'class'
)



rpart.plot(arbol, type = 2 , extra=0 , under = TRUE , fallen.leaves = TRUE, box.palette = 'BuGn',
           main='Ciudad o no', cex=0.5)

#Prediccion
persona <- data.frame(
  VIC_SEXO =c(2) ,
  VIC_EDAD = c(33) ,
  VIC_ESCOLARIDAD = c(59),
  INST_DONDE_DENUNCIO =c(3)
)


result <- predict(arbol, persona, type='prob')
result

