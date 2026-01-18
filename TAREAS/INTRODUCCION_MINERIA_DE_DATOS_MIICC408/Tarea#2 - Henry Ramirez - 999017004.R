#Nombre: Henry eduardo Ramírez Rojas
#Carnet: 999017004
#INTRODUCCIÓN A LA MINERÍA DE DATOS



#Carga de librerias
library(arules)
library(readxl)

#Carga del archivo xlxs
datos <- read_excel("C:\\Users\\hedua\\Downloads\\graduados-superior-2023.xlsx")
data.frame(1:ncol(datos), colnames(datos))

#Eliminamos las columnas de Año
datos <- datos[, -1] 


#-----Reglas para el sector Privado
datos_privado <- subset(datos,Sector=="Privado")
data.frame(1:ncol(datos_privado), colnames(datos_privado))
datos_privado<-datos_privado[,-7]
reglas_privado <- apriori(datos_privado, parameter = list(support=0.25, confidence = 0.45)) 
inspect(reglas_privado[0:10])
#Comentario: Los resultados muestran que en el sector privado la mayoría 
#de los participantes son mujeres (58.04 %) con formación a nivel de licenciatura (59.16 %).



#-----Reglas para el sector Público
datos_publico <- subset(datos,Sector=="Público")
data.frame(1:ncol(datos_publico), colnames(datos_publico))
datos_publico<-datos_publico[,-7]
reglas_publico <- apriori(datos_publico, parameter = list(support=0.25, confidence = 0.45)) 
inspect(reglas_publico[0:16])
#Comentario: En el sectot publico predominan las mujeres (64.35%) con nivel educativo de 
#licenciatura (53.14%), principalmente con edades entre 27 y 35 años (26.65%).





#-----Reglas para el pueblo Xinka
datos_xinka <- subset(datos,Pueblo_Pertenencia=="Xinka")
data.frame(1:ncol(datos_xinka), colnames(datos_xinka))
datos_xinka  <- datos_xinka [,-8]
reglas_xinka <- apriori(datos_xinka , parameter = list(support=0.3, confidence = 0.5)) 
inspect(reglas_xinka[0:39])
#Comentario: En el grupo Xinca predominan los hombres (59.09%) 
#del sector privado (77.27%) con nivel educativo técnico (75.00%).




#---- Reglas para el pueblo Extranjero
datos_extra <- subset(datos,Pueblo_Pertenencia=="Extranjero")
data.frame(1:ncol(datos_extra), colnames(datos_extra))
datos_extra  <- datos_extra [,-8]
reglas_extra <- apriori(datos_extra , parameter = list(support=0.3, confidence = 0.5)) 
inspect(reglas_extra[0:29])
#Comentario: En el grupo Extranjero predominan las mujeres (55.91%) 
#del sector privado en Guatemala (80.00%), con nivel educativo de licenciatura (51.61%).



#Reglas para genero hombre y sector publico
datos_hombre <- subset(datos,Sexo=="Hombre" & Sector=='Público')
data.frame(1:ncol(datos_hombre), colnames(datos_hombre))
datos_hombre  <- datos_hombre [,-c(4,7)]
reglas_extra <- apriori(datos_hombre , parameter = list(support=0.25, confidence = 0.45)) 
inspect(reglas_extra[0:12])
#Comentario: En los hombres del sector público predominan los ladinos (63.16%) 
#del departamento de Guatemala (47.27%) con nivel educativo de licenciatura (57.12%).


