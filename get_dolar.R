# Funcionar para obtener y guardar valores de API dolar

logs <- function(direccion = "./dolar_log.csv") {
  if (file.exists(direccion)) {
    message("archivo log encontrado,\nresultados guardados en: ", direccion)
    list(direccion = direccion, append = TRUE)
  } else {
    file.create(direccion)
    message("Archivo de resultados creado en: ", direccion)
    list(direccion = direccion, append = FALSE)
  }
}

#file.remove("./dolar_log.csv")

get_dolar <- function(direccion = NULL) {
  if (!curl::has_internet()) {
    message("No internet")
    return(invisible(FALSE))
  }

  resp <- httr::GET("https://dolarapi.com/v1/dolares")
  resp_parsed <- data.table::rbindlist(httr::content(resp, as = "parsed"), fill = TRUE)

  direc_info <- logs(if (is.null(direccion)) "./dolar_log.csv" else direccion)

  readr::write_csv(resp_parsed,
                   file = direc_info$direccion,
                   append = direc_info$append)

  invisible(list(path = direc_info$direccion,
                 appended = direc_info$append,
                 rows_written = nrow(resp_parsed)))
}

get_dolar()

