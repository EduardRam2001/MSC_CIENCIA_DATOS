#Nombre: Henry eduardo Ramírez Rojas
#Carnet: 999017004
#INTRODUCCIÓN A LA MINERÍA DE DATOS

#Carga de librerias
library(readxl)
library(arules)
library(ggplot2)
library(ggalt)



#Carga de la data
data <- read_excel("C:\\Users\\hedua\\Downloads\\base-de-datos-violencia-intrafamiliar-ano-2024_v3.xlsx")



data_vic <- data[, c("HEC_AREA", "HEC_DEPTO", "VIC_EDAD", "VIC_ESCOLARIDAD", "VIC_EST_CIV","VIC_REL_AGR","INST_DONDE_DENUNCIO")]
data_vic  <- subset(data_vic , HEC_DEPTO==1)
data_vic  <- data_vic [, -2]
data_vic[is.na(data_vic)] <- -1

cluster <- kmeans(data_vic, centers = 4)


ggplot(data_vic, aes(x = INST_DONDE_DENUNCIO, y = VIC_EDAD, color =as.factor(cluster$cluster)))+
  geom_point()+
  geom_point(data = as.data.frame(cluster$centers), aes(x =  INST_DONDE_DENUNCIO, y = VIC_EDAD), color="black", size=4, shape=17)+
  labs(title = "INSTITUCION DONDE DENUNCIO VS EDAD VICTIMA") +
  theme_minimal() +
  xlim(0, NA)

