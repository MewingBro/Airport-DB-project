use HospitalABC
GO

CREATE NONCLUSTERED INDEX Indice_Paciente
ON Hospital.Paciente(Nombre ASC, IdPaciente ASC)

CREATE NONCLUSTERED INDEX Indice_Agenda
ON Hospital.AgendaMedico(Fecha DESC)

CREATE PROCEDURE Crear_Paciente
--VARIABLES
@Cedula INT,
@IdTipoIdentificacion INT,
@Nombre VARCHAR(20), 
@Apellidos VARCHAR(50), 
@IdNacionalidad INT, 
@FechaNacimiento DATE, 
@IdSexo INT,
@IdEstadoCivil INT, 
@IdProvincia INT,
@IdCanton INT, 
@IdDistrito INT,
@PuntosReferencia varchar(75),
@IdTipoAtencion INT, 
@Email VARCHAR(40),
@TipoEmail INT,
@Telefono VARCHAR(8),
@TipoTelefono INT

AS
BEGIN
	BEGIN TRY
		BEGIN TRANSACTION 
		
		INSERT INTO Hospital.Domicilio
		VALUES (@IdProvincia,
				@IdCanton,
				@IdDistrito,
				@PuntosReferencia)

		INSERT INTO Hospital.Paciente
		VALUES (@Cedula,
				@IdTipoIdentificacion,
				@Nombre,
				@Apellidos,
				@IdNacionalidad,
				@FechaNacimiento,
				@IdSexo,
				@IdEstadoCivil,
				@@IDENTITY,
				@IdTipoAtencion)

		INSERT INTO Hospital.Email
		VALUES (@Cedula,
				@Email,
				@TipoEmail)
		INSERT INTO Hospital.Telefono
		VALUES (@Cedula,
				@Telefono,
				@TipoTelefono)
		COMMIT TRANSACTION
	END TRY
	BEGIN CATCH
			SELECT
			ERROR_NUMBER() AS 'Número de Error',
			ERROR_LINE() AS 'Línea',
			ERROR_MESSAGE() AS 'Mensaje';
	ROLLBACK TRANSACTION 
	END CATCH
END
go

------------------------------------------------------------------------------------------

CREATE PROCEDURE Consultar_Paciente 
@Cedula INT
AS
BEGIN
     	SELECT P.IdPaciente AS 'Cédula Paciente',
			   T.TipoIdentificacion AS 'Tipo Identificación',
			   P.Nombre,
			   P.Apellidos,
			   N.Nacionalidad AS 'Nacionalidad',
			   P.FechaNacimiento AS 'Fecha Nacimiento',
			   SE.Sexo AS 'Género',
			   EC.EstadoCivil AS 'Estado Civil',
			   PRO.Provincia,
			   CAN.Canton,
			   DIS.Distrito,
			   DOM.PuntosReferencia AS 'Dirección',
			   TIP.TipoAtencion AS 'Tipo de Atención',
			   EM.Email,
			   TP.TipoContacto AS 'Tipo email',
			   TEL.Telefono,
			   TP.TipoContacto AS 'Tipo Teléfono'
	
		 FROM Hospital.Paciente AS P 
		
	     INNER JOIN Hospital.TipoIdentificacion AS T ON P.IdTipoIdentificacion = T.IdTipoIdentificacion
		 INNER JOIN Hospital.Nacionalidad AS N ON P.IdNacionalidad = N.IdNacionalidad
	   	 INNER JOIN Hospital.Domicilio AS DOM ON P.IdDomicilio = DOM.IdDomicilio
	     INNER JOIN Hospital.Sexo AS SE ON P.IdSexo = SE.IdSexo
	     INNER JOIN Hospital.EstadoCivil AS EC ON P.IdEstadoCivil = EC.IdEstadoCivil
	     INNER JOIN Hospital.Provincia AS PRO ON DOM.IdProvincia = PRO.IdProvincia
	     INNER JOIN Hospital.Canton AS CAN ON DOM.IdCanton = CAN.IdCanton
	     INNER JOIN Hospital.Distrito AS DIS ON DOM.IdDistrito = DIS.IdDistrito
	     INNER JOIN Hospital.TipoAtencion AS TIP ON P.IdTipoAtencion = TIP.IdTipoAtencion 
		 INNER JOIN Hospital.Telefono AS TEL ON TEL.IdPaciente = P.IdPaciente
		 INNER JOIN Hospital.Email AS EM ON EM.IdPaciente = P.IdPaciente
 		 INNER JOIN Hospital.TipoContacto AS TP 
										  ON TP.IdTipoContacto = TEL.IdTipoContacto 
										  AND TP.IdTipoContacto = EM.IdTipoContacto

		 WHERE P.IdPaciente = @Cedula
END
GO

------------------------------------------------------------------------------------------

CREATE PROCEDURE Borrar_Paciente
@Cedula INT
AS
BEGIN
	BEGIN TRY
		BEGIN TRANSACTION 
			DECLARE @IdBorrarDireccion INT
			SET @IdBorrarDireccion =  (SELECT IdDomicilio FROM Hospital.Paciente WHERE IdPaciente = @Cedula) 
		
			DELETE Hospital.Telefono WHERE IdPaciente= @Cedula
			DELETE Hospital.Email WHERE IdPaciente= @Cedula
			DELETE Hospital.NucleoFamiliar WHERE IdPaciente = @Cedula
			DELETE Hospital.Paciente WHERE IdPaciente= @Cedula
			DELETE Hospital.Domicilio WHERE IdDomicilio = @IdBorrarDireccion	
			PRINT 'Se eliminó con éxito el registro del paciente.'
		COMMIT TRANSACTION	
	END TRY
	BEGIN CATCH
			PRINT 'No se completó la operación. Ocurrió un error al intentar eliminar al paciente.'
			SELECT
			ERROR_NUMBER() AS 'Número de Error',
			ERROR_LINE() AS 'Línea',
			ERROR_MESSAGE() AS 'Mensaje';
			ROLLBACK TRANSACTION 
	END CATCH
END
GO

-------------------------------------------------------------------------------------------

CREATE PROCEDURE Actualizar_Paciente
--VARIABLES
@Cedula INT,
@IdTipoIdentificacion INT,
@Nombre VARCHAR(20), 
@Apellidos VARCHAR(50), 
@IdNacionalidad INT, 
@FechaNacimiento DATE, 
@IdSexo INT,
@IdEstadoCivil INT, 
@IdProvincia INT,
@IdCanton INT, 
@IdDistrito INT,
@PuntosReferencia varchar(75),
@IdTipoAtencion INT, 
@Email VARCHAR(40),
@TipoEmail INT,
@Telefono VARCHAR(8),
@TipoTelefono INT
AS
BEGIN
	BEGIN TRY
		BEGIN TRANSACTION 
		
		UPDATE Hospital.Domicilio
		SET IdProvincia = @IdProvincia,
			IdCanton = @IdCanton,
			IdDistrito = @IdDistrito,
			PuntosReferencia = @PuntosReferencia
		WHERE IdDomicilio = (SELECT IdDomicilio FROM Hospital.Paciente WHERE IdPaciente = @Cedula)
		
		UPDATE Hospital.Paciente
		SET IdTipoIdentificacion = @IdTipoIdentificacion,
			Nombre = @Nombre,
			Apellidos = @Apellidos,
			IdNacionalidad = @IdNacionalidad,
			FechaNacimiento = @FechaNacimiento,
			IdSexo = @IdSexo,
			IdEstadoCivil = @IdEstadoCivil,
			IdTipoAtencion = @IdTipoAtencion
		WHERE IdPaciente = @Cedula

		UPDATE Hospital.Email
		SET Email = @Email,
			IdTipoContacto = @TipoEmail
		WHERE IdPaciente = @Cedula

		UPDATE Hospital.Telefono
		SET Telefono = @Telefono,
			IdTipoContacto = @TipoTelefono
		WHERE IdPaciente = @Cedula

		COMMIT TRANSACTION
	END TRY
	BEGIN CATCH
			PRINT 'No se completó la operación. Ocurrió un error al intentar eliminar al paciente.'
			SELECT
			ERROR_NUMBER() AS 'Número de Error',
			ERROR_LINE() AS 'Línea',
			ERROR_MESSAGE() AS 'Mensaje';
	ROLLBACK TRANSACTION 
	END CATCH
END
go

--exec Crear_Paciente 115340085,1,'Danny','Matarrita Solis',1,'1993-04-03',2,1,1,103,10102,'av 4',1,'dmatarrita@gmail.com',1,'88118811',1
--EXEC Consultar_Paciente 115340085
--exec Actualizar_Paciente 115340085,1,'Danny','Matarrita Solis',1,'1993-04-03',2,1,1,103,10301,'av 4',1,'dmatarrita@gmail.com',1,'88118811',1
--EXEC Borrar_Paciente 115340085

--------------------------------------------------------------------------------------------
-----------------------------------CRUD PARA CITAS------------------------------------------
--------------------------------------------------------------------------------------------

CREATE PROCEDURE Crear_Cita
@IdMedico INT,
@IdPaciente INT,
@Fecha DATE, 
@Hora TIME,
@Duracion TIME,
@IdSucursal INT
AS
BEGIN
	BEGIN TRY
		BEGIN TRANSACTION
		--VERIFICA HORARIO 
		IF ((SELECT DATEPART(HOUR, @Hora)) BETWEEN 7 AND 16)   
			BEGIN
			--VERIFICA QUE EL DIA SELECCIONADO NO SEA SABADO NI DOMINGO
			IF (SELECT DATEPART(WEEKDAY, @Fecha)) != 1 AND (SELECT DATEPART(WEEKDAY, @Fecha)) != 7
				BEGIN	
					--VERIFICAR LA CANTIDAD DE CITAS ALMACENADAS POR MEDICO EN EL DIA SELECCIONADO
					IF (SELECT COUNT(*) FROM Hospital.AgendaMedico WHERE IdMedico = @IdMedico
					AND Fecha = @Fecha) <= 8 --MAXIMO DE CITAS DIARIAS POR MEDICO 
					BEGIN			
						--VERIFICAR QUE LA HORA NO SEA LA MISMA ENTRE LAS CITAS
						IF (SELECT COUNT(*) FROM Hospital.AgendaMedico WHERE IdMedico = @IdMedico
						AND Fecha = @Fecha
						AND Hora = @Hora) = 0
						BEGIN					
							--VERIFICAR LA DURACION DE LAS CITAS MEDICAS
							IF (DATEDIFF ( MINUTE , @Hora , @Duracion)) >= 30
							AND (DATEDIFF ( MINUTE , @Hora , @Duracion)) < 120
							BEGIN				
								--VERIFICAR QUE NO CHOQUEN LOS HORARIOS
								IF (SELECT COUNT(*) FROM Hospital.AgendaMedico WHERE IdMedico = @IdMedico
									AND Fecha = @Fecha
									AND @Hora BETWEEN Hora AND Duracion
									AND @Duracion BETWEEN Hora AND Duracion) = 0
									BEGIN
										INSERT INTO Hospital.AgendaMedico
										VALUES (@IdMedico,
												@IdPaciente,
												@Fecha,
												@Hora,
												@Duracion,
												@IdSucursal)
												PRINT 'Se agendó la cita con éxito'
									END
								--EN CASO LA DURACION DE LA CITA, CHOQUE EN EL HORARIO DE OTRA
								ELSE
									BEGIN
									PRINT 'No se pudo agendar la cita, el médico aún está atendiendo a otro paciente'
									END
							END
							--EN CASO QUE LA CITA DURE MENOS DE 30 MINUTOS
							ELSE
								BEGIN
								PRINT 'La duración de la cita debe ser de al menos 30 minutos y con un máximo de dos horas'
								END					
						END
					--EN CASO QUE EL MEDICO TENGA UNA CITA ASIGNADA A ESA MISMA HORA
					ELSE
						BEGIN
						PRINT 'El médico seleccionado ya tiene un paciente asignado en esa hora, elija una diferente'
						END
					END
				--EN CASO QUE YA ESTEN ASIGNADAS EL NUMERO MAXIMO DE CITAS DIARIAS POR MEDICO
				ELSE
					BEGIN
					PRINT 'El médico seleccionado ya tiene asignado el máximo de citas diarias, no se puede solicitar la cita'
					END
			END
			--EN CASO QUE SE SELECCIONE DIA SABADO O DOMINGO
			ELSE
				BEGIN 
				PRINT 'El horario de atención es únicamente de Lunes a Viernes'
				END
		END
		--EN CASO QUE SE SELECCIONE HORARIO NO HABIL
		ELSE
			BEGIN
			PRINT 'La hora seleccionada para la cita debe ser entre 7:00am y 4:00pm'
			END
		COMMIT TRANSACTION
	END TRY
	BEGIN CATCH
			SELECT
			ERROR_NUMBER() AS 'Número de Error',
			ERROR_LINE() AS 'Línea',
			ERROR_MESSAGE() AS 'Mensaje';
	ROLLBACK TRANSACTION 
	END CATCH
END
GO

--EXEC Crear_Cita 107560923, 110930596, '2021-08-02', '7:19', '8:30', 1
--select * from hospital.AgendaMedico ORDER BY Fecha
--EXEC Eliminar_Cita 115340085, '2021-08-02', '07:19
------------------------------------------------------------------------------------
CREATE PROCEDURE Eliminar_Cita
@IdPaciente INT, 
@Fecha DATE, 
@Hora VARCHAR(5)
AS
BEGIN
	BEGIN TRY
		BEGIN TRANSACTION
			DELETE Hospital.AgendaMedico WHERE IdPaciente= @IdPaciente
										 AND Fecha = @Fecha
										 AND Hora= @Hora
		PRINT 'Se eliminó con éxito la cita del paciente.'
		COMMIT TRANSACTION	
	END TRY
	BEGIN CATCH
			PRINT 'No se completó la operación. Ocurrió un error al intentar eliminar la cita.'
			SELECT
			ERROR_NUMBER() AS 'Número de Error',
			ERROR_LINE() AS 'Línea',
			ERROR_MESSAGE() AS 'Mensaje';
			ROLLBACK TRANSACTION 
	END CATCH
END
GO

CREATE PROCEDURE Consultar_Cita
@Cedula INT 
AS
BEGIN
	SELECT AG.IdAgendaMedico 'Consecutivo',
		   CONCAT(MED.Nombre, ' ', MED.Apellidos) 'Médico',	
		   CONCAT(PAC.Nombre, ' ', PAC.Apellidos) 'Paciente',
		   CONVERT(VARCHAR, AG.Fecha ,106) 'Fecha',
		   CONVERT(VARCHAR, AG.Hora, 24) 'Hora',
		   CONVERT(VARCHAR, DATEDIFF ( MINUTE , AG.Hora , AG.Duracion), 24) 'Duración',
		   SUC.Sucursal 		   

	FROM Hospital.AgendaMedico AS AG
	INNER JOIN Hospital.Medico AS MED ON MED.IdMedico = AG.IdMedico
	INNER JOIN Hospital.Paciente AS PAC ON PAC.IdPaciente = AG.IdPaciente
	INNER JOIN Hospital.Sucursal AS SUC ON SUC.IdSucursal = AG.IdSucursal
	
	WHERE AG.IdPaciente = @Cedula
	ORDER BY Fecha
END
GO

--EXEC Consultar_Cita 302230859

CREATE PROCEDURE Modificar_Cita
@IdAgenda INT,
@IdMedico INT,
@IdPaciente INT,
@Fecha DATE, 
@Hora TIME,
@Duracion TIME,
@IdSucursal INT
AS
BEGIN
	BEGIN TRY
		BEGIN TRANSACTION
		--VERIFICA HORARIO 
		IF ((SELECT DATEPART(HOUR, '7:19')) BETWEEN 7 AND 16)   
			BEGIN
			--VERIFICA QUE EL DIA SELECCIONADO NO SEA SABADO NI DOMINGO
			IF (SELECT DATEPART(WEEKDAY, @Fecha)) != 1 AND (SELECT DATEPART(WEEKDAY, @Fecha)) != 7
				BEGIN	
					--VERIFICAR LA CANTIDAD DE CITAS ALMACENADAS POR MEDICO EN EL DIA SELECCIONADO
					IF (SELECT COUNT(*) FROM Hospital.AgendaMedico WHERE IdMedico = @IdMedico
					AND Fecha = @Fecha) <= 8 --MAXIMO DE CITAS DIARIAS POR MEDICO 
					BEGIN			
						--VERIFICAR QUE LA HORA NO SEA LA MISMA ENTRE LAS CITAS
						IF (SELECT COUNT(*) FROM Hospital.AgendaMedico WHERE IdMedico = @IdMedico
						AND Fecha = @Fecha
						AND Hora = @Hora) = 0
						BEGIN					
							--VERIFICAR LA DURACION DE LAS CITAS MEDICAS
							IF (DATEDIFF ( MINUTE , @Hora , @Duracion)) >= 30
							AND (DATEDIFF ( MINUTE , @Hora , @Duracion)) < 120
							BEGIN				
								--VERIFICAR QUE NO CHOQUEN LOS HORARIOS
								IF (SELECT COUNT(*) FROM Hospital.AgendaMedico WHERE IdMedico = @IdMedico
									AND Fecha = @Fecha
									AND @Hora BETWEEN Hora AND Duracion
									AND @Duracion BETWEEN Hora AND Duracion) = 0
								BEGIN
								UPDATE Hospital.AgendaMedico
								SET IdMedico = @IdMedico,
									IdPaciente = @IdPaciente,
									Fecha = @Fecha,
									Hora = @Hora,
									Duracion = @Duracion,
									IdSucursal = @IdSucursal
									WHERE IdAgendaMedico = @IdAgenda
									PRINT 'Se modificó la cita con éxito'
									END
								--EN CASO LA DURACION DE LA CITA, CHOQUE EN EL HORARIO DE OTRA
							ELSE
								BEGIN
								PRINT 'No se pudo agendar la cita, el médico aún está atendiendo a otro paciente'
								END
							END
							--EN CASO QUE LA CITA DURE MENOS DE 30 MINUTOS
							ELSE
								BEGIN
								PRINT 'La duración de la cita debe ser de al menos 30 minutos y con un máximo de dos horas'
								END					
						END
					--EN CASO QUE EL MEDICO TENGA UNA CITA ASIGNADA A ESA MISMA HORA
					ELSE
						BEGIN
						PRINT 'El médico seleccionado ya tiene un paciente asignado en esa hora, elija una diferente'
						END
					END
				--EN CASO QUE YA ESTEN ASIGNADAS EL NUMERO MAXIMO DE CITAS DIARIAS POR MEDICO
				ELSE
					BEGIN
					PRINT 'El médico seleccionado ya tiene asignado el máximo de citas diarias, no se puede solicitar la cita'
					END
			END
			--EN CASO QUE SE SELECCIONE DIA SABADO O DOMINGO
			ELSE
				BEGIN 
				PRINT 'El horario de atención es únicamente de Lunes a Viernes'
				END
		END
		--EN CASO QUE SE SELECCIONE HORARIO NO HABIL
		ELSE
			BEGIN
			PRINT 'La hora seleccionada para la cita debe ser entre 7:00am y 4:00pm'
			END
		COMMIT TRANSACTION
	END TRY
	BEGIN CATCH
			SELECT
			ERROR_NUMBER() AS 'Número de Error',
			ERROR_LINE() AS 'Línea',
			ERROR_MESSAGE() AS 'Mensaje';
	ROLLBACK TRANSACTION 
	END CATCH
END
GO
	

--EXEC Modificar_Cita 11, 107560923, 110930596, '2021-08-02', '8:19', '9:30', 1




----------------------------EXPEDIENTE MEDICO-----------------------------------------------
---------------------------------DATOS PACIENTE-----------------------------
--EXEC ConsultarPacienteExpediente 103690523
--------------------------------------------
CREATE PROCEDURE ConsultarPacienteExpediente
@Cedula INT
AS
	BEGIN 
				-------------DATOS PACIENTE-------------
		SELECT P.IdPaciente AS 'Cédula Paciente',
			   isnull(T.TipoIdentificacion, 'No aplica') AS 'Tipo Identificación',
			   isnull(P.Nombre, 'No aplica') AS 'Nombre',
			   isnull(P.Apellidos, 'No aplica') AS 'Apellidos',
			   isnull(N.Nacionalidad, 'No aplica') AS 'Nacionalidad',
			   isnull(P.FechaNacimiento, 'No aplica') AS 'Fecha Nacimiento',
			   isnull(S.Sexo, 'No aplica') AS 'Género',
			   isnull(EC.EstadoCivil, 'No aplica') AS 'Estado Civil',
			   isnull(TIP.TipoAtencion, 'No aplica') AS 'Tipo de Atención',
			   --DATOS DOMICILIO--
			   isnull(PRO.Provincia, 'No aplica') AS 'Provincia',
			   isnull(CAN.Canton, 'No aplica') AS 'Cantón',
			   isnull(DIS.Distrito, 'No aplica') AS 'Distrito',
			   isnull(DOM.PuntosReferencia, 'No aplica') AS 'Dirección',
			   --CONTACTO PACIENTE--
			   isnull(EMP.Email, 'No aplica') AS 'Correo electrónico paciente',
			   isnull(TEP.Telefono, 'No aplica') AS 'Teléfono paciente'
		FROM Hospital.Paciente AS P 
		----------------DATOS PACIENTE------------------
		INNER JOIN Hospital.TipoIdentificacion AS T ON P.IdTipoIdentificacion = T.IdTipoIdentificacion
		INNER JOIN Hospital.Nacionalidad AS N ON P.IdNacionalidad = N.IdNacionalidad
		INNER JOIN Hospital.Sexo AS S ON S.IdSexo = P.IdSexo
		INNER JOIN Hospital.EstadoCivil as EC ON EC.IdEstadoCivil = P.IdEstadoCivil
		INNER JOIN Hospital.TipoAtencion AS TIP ON P.IdTipoAtencion = TIP.IdTipoAtencion
		--DATOS DOMICILIO--
		INNER JOIN Hospital.Domicilio AS DOM ON P.IdDomicilio = DOM.IdDomicilio
		INNER JOIN Hospital.Provincia AS PRO ON DOM.IdProvincia = PRO.IdProvincia
		INNER JOIN Hospital.Canton AS CAN ON DOM.IdCanton = CAN.IdCanton
		INNER JOIN Hospital.Distrito AS DIS ON DOM.IdDistrito = DIS.IdDistrito
		--CONTACTO PACIENTE--
		INNER JOIN Hospital.Email AS EMP ON EMP.IdPaciente = P.IdPaciente
		INNER JOIN Hospital.Telefono AS TEP ON TEP.IdPaciente = P.IdPaciente
		WHERE P.IdPaciente = @Cedula
	END
GO

---------------------------------DATOS ENFERMEDAD-----------------------------
--EXEC ConsultarEnfermedadesExpediente 103690523
-----------------------------------------------
CREATE PROCEDURE ConsultarEnfermedadesExpediente
@Cedula INT
AS
	BEGIN 
				-------------DATOS PACIENTE-------------
		SELECT P.IdPaciente AS 'Cédula Paciente',
			   ---------------DATOS ENFERMEDADES--------------
			   isnull(ENF.Enfermedad, 'No aplica') AS 'Enfermedades presentadas',
			   isnull(ENFXPAC.FechaDiagnostico, 'No aplica') AS 'Fecha diagnosticada',
			   isnull(ENF.Descripcion, 'No aplica') AS 'Descripción enfermedad',
			   ------------------DATOS MEDICO----------------
			   isnull(MED.IdMedico, 'No aplica') AS 'Cédula Médico',
			   isnull(TP.TipoIdentificacion, 'No aplica') AS 'Tipo Identificación Médico',
			   isnull(MED.Nombre, 'No aplica') AS 'Nombre Médico diagnosticador',
			   isnull(MED.Apellidos, 'No aplica') AS 'Apellidos Médico diagnosticador',
			   isnull(ESP.Especialidad, 'No aplica') AS 'Especialidad Médico',
			   isnull(EX.Experiencia, 'No aplica') AS 'Experiencia Médico',
			   --DATOS CONTACTO MEDICO--
			   isnull(EMD.Email, 'No aplica') AS 'Correo electrónico Médico',
			   isnull(TED.Telefono, 'No aplica') AS 'Teléfono Médico'	  
		FROM Hospital.Paciente AS P 
		----------------DATOS ENFERMEDAD----------------
		INNER JOIN Hospital.EnfermedadPaciente AS ENFXPAC ON ENFXPAC.IdPaciente = P.IdPaciente
		INNER JOIN Hospital.Enfermedad AS ENF ON ENFXPAC.IdEnfermedad = ENF.IdEnfermedad
		 ------------------DATOS MEDICO----------------
		INNER JOIN Hospital.CarreraProfesional AS CP ON CP.IdCarreraProfesional = ENFXPAC.IdCarreraProfesional
		INNER JOIN Hospital.Medico AS MED ON MED.IdMedico = CP.IdMedico
		INNER JOIN Hospital.TipoIdentificacion AS TP ON MED.IdTipoIdentificacion = TP.IdTipoIdentificacion
		INNER JOIN Hospital.Especialidad AS ESP ON ESP.IdEspecialidad = CP.IdEspecialidad
		INNER JOIN Hospital.Experiencia AS EX ON EX.IdExperiencia = CP.IdExperiencia
		--DATOS CONTACTO Medico--
		INNER JOIN Hospital.EmailDoc AS EMD ON EMD.IdMedico = MED.IdMedico
		INNER JOIN Hospital.TelefonoDoc AS TED on TED.IdMedico = MED.IdMedico
		WHERE P.IdPaciente = @Cedula
	END
GO

---------------------------------DATOS CITAS-----------------------------
--EXEC ConsultarCitasExpediente 103690523
----------------------------------------
CREATE PROCEDURE ConsultarCitasExpediente
@Cedula INT
AS
	BEGIN
		SELECT P.IdPaciente AS 'Cédula Paciente',
			   ---------------CITAS MEDICAS------------
			   isnull(AM.Fecha, 'No aplica') AS 'Fecha Cita Médica',
			   isnull(AM.Hora, 'No aplica') AS 'Hora Cita Médica',
			   isnull(SU.Sucursal, 'No aplica') AS 'Sucursal de la cita',
			   isnull(MEDC.Nombre, 'No aplica') AS 'Nombre Médico que atendió',
			   isnull(MEDC.Apellidos, 'No aplica') AS 'Apellidos Médico que atendió',
			   ------------MEDICAMENTOS RECETADOS--------
			   isnull(M.Medicamento, 'No aplica') AS 'Medicamento recetado',
			   isnull(MR.Indicaciones, 'No aplica') AS 'Indicaciones del médico',
			   isnull(AM.Fecha, 'No aplica') AS 'Fecha prescripión',
			   isnull(M.FechaVencimiento, 'No aplica') AS 'Fecha vencimiento',
			   isnull(CF.CasaFarmaceutica, 'No aplica') AS 'Casa Farmacéutica',
			   isnull(M.Descripcion, 'No aplica') AS 'Descripción Medicamento'
		FROM Hospital.Paciente AS P 
		---------------CITAS MEDICAS----------------
		INNER JOIN Hospital.AgendaMedico AS AM ON P.IdPaciente = AM.IdPaciente
		INNER JOIN Hospital.Sucursal AS SU ON SU.IdSucursal = AM.IdSucursal
		INNER JOIN Hospital.Medico AS MEDC ON MEDC.IdMedico = AM.IdMedico
		--------------MEDICAMENTOS RECETADOS----------
		INNER JOIN Hospital.MedicamentoRecetado AS MR ON MR.IdAgendaMedico = AM.IdAgendaMedico
		INNER JOIN Hospital.Medicamento AS M ON M.IdMedicamento = MR.IdMedicamento
		INNER JOIN Hospital.CasaFarmaceutica AS CF ON CF.IdCasaFarmaceutica = M.IdCasaFarmaceutica
		WHERE P.IdPaciente = @Cedula
	END
GO

---------------------------------------------------------------------------------
--EXEC ConsultarExpediente 103690523

CREATE PROCEDURE ConsultarExpediente
@CEDULA INT
AS 
	BEGIN
		EXEC ConsultarPacienteExpediente @Cedula
		EXEC ConsultarEnfermedadesExpediente @Cedula
		EXEC ConsultarCitasExpediente @Cedula
	END
GO