# LibroTrueque

Aplicación web en **ASP.NET Web Forms (C#)** y **SQL Server** para el intercambio de libros escolares entre padres.

## Funcionalidades
- **Registro e inicio de sesión** de padres (`Default.aspx`, `Registro.aspx`).
- **Mis libros disponibles:** agregar, ver, editar y eliminar libros (`MisLibros.aspx`).
- **Libros que necesito:** agregar, ver y eliminar libros buscados (`Necesito.aspx`).
- **Catálogo:** ver libros disponibles de otros padres, buscar por título o grado y proponer intercambios (`Catalogo.aspx`).
- **Mis intercambios:** ver propuestas recibidas y enviadas, aceptar o rechazar. Al aceptar, ambos padres ven el teléfono del otro y los libros pasan a estado intercambiado (`Intercambios.aspx`).

## Tecnologías
- ASP.NET Web Forms (.NET Framework 4.7.2) con C#
- SQL Server con ADO.NET (`SqlConnection`, `SqlCommand`, `SqlDataAdapter`, `SqlParameter`)
- HTML5 y CSS3 responsivo (`Estilos.css`)

## Cómo ejecutar el proyecto
1. Ejecutar el script `LibroTrueque.sql` en SQL Server para crear la base de datos y los datos de prueba.
2. Verificar la cadena de conexión `"LibroTrueque"` en `LibroTrueque Angel Mature/Web.config`.
3. Abrir `LibroTrueque Angel Mature.slnx` en Visual Studio y presionar **F5**.

### Usuarios de prueba
- **Correos:** `angel@correo.com`, `maria@correo.com`, `carlos@correo.com`
- **Contraseña:** `123456`
