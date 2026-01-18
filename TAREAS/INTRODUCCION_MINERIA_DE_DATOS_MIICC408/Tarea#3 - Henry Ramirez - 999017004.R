#Nombre: Henry eduardo Ramírez Rojas
#Carnet: 999017004
#INTRODUCCIÓN A LA MINERÍA DE DATOS

#Carga de librerias
library(readxl)
library(arules)
library(fim4r)

#Carga de la data
data <- read_excel("C:\\Users\\hedua\\Downloads\\base-de-datos-violencia-intrafamiliar-ano-2024_v3.xlsx")


#-----------------Patron 1 (Datos de la victima) ------------------------

data_victima <- data[, c("QUIEN_REPORTA", "VIC_SEXO", "VIC_EST_CIV","VIC_TRABAJA","VIC_REL_AGR")]

#Se filtra las columnas para tener datos diferente a nulo
data_victima <- na.omit(data_victima)


reglas_vic <- fim4r(data_victima, method="fpgrowth", target ="rules", supp =.2, conf=.5)
rf_vic <- as(reglas_vic, "data.frame")








#-----------------Patron 2 (Datos del hecho)  -------------------------

data_hecho <- data[, c("HEC_AREA", "HEC_TIPAGRE", "HEC_DEPTO","INST_DONDE_DENUNCIO")]

#Se filtra las columnas para tener datos diferente a nulo
data_hecho <- na.omit(data_hecho)



reglas_hecho <- fim4r(data_hecho, method="fpgrowth", target ="rules", supp =.2, conf=.5)

rf_hecho <- as(reglas_hecho, "data.frame")






#-----------------Patron 3 (Agresor)  -------------------------
data_agresor <- data[, c("AGR_SEXO", "AGR_EST_CIV", "AGR_DEDICA","INST_DONDE_DENUNCIO","LEY_APLICABLE")]

#Se filtra las columnas para tener datos diferente a nulo
data_agresor <- na.omit(data_agresor)

reglas_agr <- fim4r(data_agresor, method="fpgrowth", target ="rules", supp =.2, conf=.5)
rf_agresor <- as(reglas_agr, "data.frame")