USE [HospitalABC]
GO

CREATE VIEW Expediente_Medico AS
SELECT P.IdPaciente AS 'Cédula Paciente',
	   isnull(T.TipoIdentificacion, '') AS 'Tipo Identificación',
	   isnull(P.Nombre, '') AS 'Nombre',
	   isnull(P.Apellidos, '') AS 'Apellidos',
	   isnull(N.Nacionalidad, '') AS 'Nacionalidad',
	   isnull(P.FechaNacimiento, '') AS 'Fecha Nacimiento',
	   isnull(S.Sexo, '') AS 'Género',
	   isnull(EC.EstadoCivil, '') AS 'Estado Civil',
	   isnull(TIP.TipoAtencion, '') AS 'Tipo de Atención',
	   isnull(PRO.Provincia, '') AS 'Provincia',
	   isnull(CAN.Canton, '') AS 'Cantón',
	   isnull(DIS.Distrito, '') AS 'Distrito',
	   isnull(DOM.PuntosReferencia, '') AS 'Dirección',
	   isnull(EMP.Email, '') AS 'Correo electrónico paciente',
	   isnull(TEP.Telefono, '') AS 'Teléfono paciente',
	   isnull(ENF.Enfermedad, '') AS 'Enfermedades presentadas',
	   isnull(ENFXPAC.FechaDiagnostico, '') AS 'Fecha diagnosticada',
	   isnull(ENF.Descripcion, '') AS 'Descripción enfermedad',
	   isnull(MED.IdMedico, '') AS 'Cedula Medico',
	   isnull(TP.TipoIdentificacion, '') AS 'Tipo Identificación Médico',
	   isnull(MED.Nombre, '') AS 'Nombre Médico diagnosticador',
	   isnull(MED.Apellidos, '') AS 'Apellidos Médico diagnosticador',
	   isnull(ESP.Especialidad, '') AS 'Especialidad Médico',
	   isnull(EX.Experiencia, '') AS 'Experiencia Médico',
	   isnull(EMD.Email, '') AS 'Correo electrónico Médico',
	   isnull(TED.Telefono, '') AS 'Teléfono Médico',
	   isnull(AM.Fecha, '') AS 'Fecha Cita Médica',
	   isnull(AM.Hora, '') AS 'Hora Cita Médica',
	   isnull(SU.Sucursal, '') AS 'Sucursal de la cita',
	   isnull(MEDC.IdMedico, '') AS 'Cédula Médico',
	   isnull(MEDC.Nombre, '') AS 'Nombre Médico que atendió',
	   isnull(MEDC.Apellidos, '') AS 'Apellidos Médico que atendió',
	   isnull(M.Medicamento, '') AS 'Medicamento recetado',
	   isnull(MR.Indicaciones, '') AS 'Indicaciones del médico',
	   isnull(AM.Fecha, '') AS 'Fecha prescripión',
	   isnull(M.FechaVencimiento, '') AS 'Fecha vencimiento',
	   isnull(CF.CasaFarmaceutica, '') AS 'Casa Farmacéutica',
	   isnull(M.Descripcion, '') AS 'Descripción Medicamento'
FROM Hospital.Paciente AS P 
INNER JOIN Hospital.TipoIdentificacion AS T ON P.IdTipoIdentificacion = T.IdTipoIdentificacion
INNER JOIN Hospital.Nacionalidad AS N ON P.IdNacionalidad = N.IdNacionalidad
INNER JOIN Hospital.Sexo AS S ON S.IdSexo = P.IdSexo
INNER JOIN Hospital.EstadoCivil as EC ON EC.IdEstadoCivil = P.IdEstadoCivil
INNER JOIN Hospital.TipoAtencion AS TIP ON P.IdTipoAtencion = TIP.IdTipoAtencion
INNER JOIN Hospital.Domicilio AS DOM ON P.IdDomicilio = DOM.IdDomicilio
INNER JOIN Hospital.Provincia AS PRO ON DOM.IdProvincia = PRO.IdProvincia
INNER JOIN Hospital.Canton AS CAN ON DOM.IdCanton = CAN.IdCanton
INNER JOIN Hospital.Distrito AS DIS ON DOM.IdDistrito = DIS.IdDistrito
INNER JOIN Hospital.Email AS EMP ON EMP.IdPaciente = P.IdPaciente
INNER JOIN Hospital.Telefono AS TEP ON TEP.IdPaciente = P.IdPaciente
FULL OUTER JOIN Hospital.EnfermedadPaciente AS ENFXPAC ON ENFXPAC.IdPaciente = P.IdPaciente
LEFT JOIN Hospital.Enfermedad AS ENF ON ENFXPAC.IdEnfermedad = ENF.IdEnfermedad
LEFT JOIN Hospital.CarreraProfesional AS CP ON CP.IdCarreraProfesional = ENFXPAC.IdCarreraProfesional
LEFT JOIN Hospital.Medico AS MED ON MED.IdMedico = CP.IdMedico
LEFT JOIN Hospital.TipoIdentificacion AS TP ON MED.IdTipoIdentificacion = TP.IdTipoIdentificacion
LEFT JOIN Hospital.Especialidad AS ESP ON ESP.IdEspecialidad = CP.IdEspecialidad
LEFT JOIN Hospital.Experiencia AS EX ON EX.IdExperiencia = CP.IdExperiencia
LEFT JOIN Hospital.EmailDoc AS EMD ON EMD.IdMedico = MED.IdMedico
LEFT JOIN Hospital.TelefonoDoc AS TED ON TED.IdMedico = MED.IdMedico
FULL OUTER JOIN Hospital.AgendaMedico AS AM ON P.IdPaciente = AM.IdPaciente
LEFT JOIN Hospital.Sucursal AS SU ON SU.IdSucursal = AM.IdSucursal
LEFT JOIN Hospital.Medico AS MEDC ON MEDC.IdMedico = AM.IdMedico
LEFT JOIN Hospital.MedicamentoRecetado AS MR ON MR.IdAgendaMedico = AM.IdAgendaMedico
LEFT JOIN Hospital.Medicamento AS M ON M.IdMedicamento = MR.IdMedicamento
LEFT JOIN Hospital.CasaFarmaceutica AS CF ON CF.IdCasaFarmaceutica = M.IdCasaFarmaceutica
WHERE MED.IdMedico IS NOT NULL OR MEDC.IdMedico IS NOT NULL
GO

CREATE VIEW Listado_Pacientes AS
SELECT ISNULL([P].[Nombre], 'No tiene') AS 'Nombre del paciente',
       ISNULL([P].[Apellidos], 'No tiene') AS 'Apellidos del paciente',
	   ISNULL([P].[IdPaciente], 0) AS 'Identificación del paciente',
	   ISNULL([TI].[TipoIdentificacion], 'No tiene') AS 'Tipo de identificación',
	   ISNULL([S].[Sexo], 'No tiene') AS 'Sexo del paciente',
	   ISNULL([EC].[EstadoCivil], 'No tiene') AS 'Estado civil del paciente',
	   ISNULL([N].[Nacionalidad], 'No tiene') AS 'Nacionalidad del paciente',
	   ISNULL([P].[FechaNacimiento], '') AS 'Fecha de nacimiento del paciente',
	   ISNULL([PRO].[Provincia], 'No tiene') AS 'Provincia del domicilio del paciente',
	   ISNULL([CAN].[Canton], 'No tiene') AS 'Canton del domicilio del paciente',
	   ISNULL([DIS].[Distrito], 'No tiene') AS 'Distirito del domicilio del paciente',
	   ISNULL([DOM].[PuntosReferencia], 'No tiene') AS 'Puntos de referecnia del domicilio del paciente',
	   ISNULL([T].[Telefono], 'No tiene') AS 'Teléfono del paciente',
	   ISNULL([TCT].[TipoContacto], 'No tiene') AS 'Tipo de contacto del teléfono',
	   ISNULL([E].[Email], 'No tiene') AS 'Correo del paciente',
	   ISNULL([TCE].[TipoContacto], 'No tiene') AS 'Tipo de contacto del correo',
	   ISNULL([TA].[TipoAtencion], 'No tiene') AS 'Tipo de atención que recibe',
	   ISNULL([NF].[Nombre], 'No tiene') AS 'Nombre del familiar',
	   ISNULL([NF].[Apellidos], 'No tiene') AS 'Apellidos del familiar',
	   ISNULL([PA].[Parentesco], 'No tiene') AS 'Parentesco del familiar',
	   ISNULL([DE].[Dependiente], 'NT') AS 'Dependencia económica del familiar',
	   ISNULL((SELECT TOP (1) [M].[Nombre]
	           FROM [Hospital].[EnfermedadPaciente] AS [EP]
			   INNER JOIN [Hospital].[Medico] AS [M] ON [EP].[IdMedico] = [M].[IdMedico]
			   WHERE [EP].[IdPaciente] = [P].[IdPaciente]), 'No tiene') AS 'Nombre del médico',
	   ISNULL((SELECT TOP (1) [M].[Apellidos]
	           FROM [Hospital].[EnfermedadPaciente] AS [EP]
			   INNER JOIN [Hospital].[Medico] AS [M] ON [EP].[IdMedico] = [M].[IdMedico]
			   WHERE [EP].[IdPaciente] = [P].[IdPaciente]), 'No tiene') AS 'Apellidos del médico',
	   ISNULL((SELECT TOP (1) [EP].[IdMedico]
	           FROM [Hospital].[EnfermedadPaciente] AS [EP]
			   WHERE [EP].[IdPaciente] = [P].[IdPaciente]), 0) AS 'Indentificación del médico',
	   ISNULL((SELECT TOP (1) [TI].[TipoIdentificacion]
	           FROM [Hospital].[EnfermedadPaciente] AS [EP]
			   INNER JOIN [Hospital].[Medico] AS [M] ON [EP].[IdMedico] = [M].[IdMedico]
			   INNER JOIN [Hospital].[TipoIdentificacion] AS [TI] ON [M].[IdTipoIdentificacion] = [TI].[IdTipoIdentificacion]
			   WHERE [EP].[IdPaciente] = [P].[IdPaciente]), 'No tiene') AS 'Tipo de indentificación del médico'
FROM [Hospital].[Paciente] AS [P]
INNER JOIN [Hospital].[TipoIdentificacion] AS [TI] ON [P].[IdTipoIdentificacion] = [TI].[IdTipoIdentificacion]
INNER JOIN [Hospital].[Sexo] AS [S] ON [P].[IdSexo] = [S].[IdSexo]
INNER JOIN [Hospital].[EstadoCivil] AS [EC] ON [P].[IdEstadoCivil] = [EC].[IdEstadoCivil]
INNER JOIN [Hospital].[Nacionalidad] AS [N] ON [P].[IdNacionalidad] = [N].[IdNacionalidad]
INNER JOIN [Hospital].[Domicilio] AS [DOM] ON [P].[IdDomicilio] = [DOM].[IdDomicilio]
INNER JOIN [Hospital].[Provincia] AS [PRO] ON [DOM].[IdProvincia] = [PRO].[IdProvincia]
INNER JOIN [Hospital].[Canton] AS [CAN] ON [DOM].[IdCanton] = [CAN].[IdCanton]
INNER JOIN [Hospital].[Distrito] AS [DIS] ON [DOM].[IdDistrito] = [DIS].[IdDistrito]
FULL OUTER JOIN [Hospital].[NucleoFamiliar] AS [NF] ON [P].[IdPaciente] = [NF].[IdPaciente]
LEFT JOIN [Hospital].[Parentesco] AS [PA] ON [NF].[IdParentesco] = [PA].[IdParentesco]
LEFT JOIN [Hospital].[DependienteEconomicamente] AS [DE] ON [NF].[IdDependiente] = [DE].[IdDependiente]
INNER JOIN [Hospital].[Telefono] AS [T] ON [P].[IdPaciente] = [T].[IdPaciente]
INNER JOIN [Hospital].[Email] AS [E] ON [P].[IdPaciente] = [E].[IdPaciente]
INNER JOIN [Hospital].[TipoContacto] AS [TCT] ON [T].[IdTipoContacto] = [TCT].[IdTipoContacto]
INNER JOIN [Hospital].[TipoContacto] AS [TCE] ON [E].[IdTipoContacto] = [TCE].[IdTipoContacto]
INNER JOIN [Hospital].[TipoAtencion] AS [TA] ON [P].[IdTipoAtencion] = [TA].[IdTipoAtencion]
GO

CREATE VIEW Pacientes_por_Enfermedad AS
SELECT ISNULL([E].[Enfermedad], 'Sin diagnosticar') AS 'Enfermedad',
	   ISNULL([E].[Descripcion], '') AS 'Descripción',
	   ISNULL([E].[AnnoDescubrimiento], '') AS 'Año de descrubimiento',
	   COUNT([EM].[IdEnfermedad]) AS 'Cantidad de pacientes', 
       COUNT([AM].[IdAgendaMedico]) AS 'Citas recibidas'
FROM [Hospital].[Enfermedad] AS [E]
FULL OUTER JOIN [Hospital].[EnfermedadPaciente] AS [EM] ON [E].[IdEnfermedad] = [EM].[IdEnfermedad]
FULL OUTER JOIN [Hospital].[AgendaMedico] AS [AM] ON [EM].[IdPaciente] = [AM].[IdPaciente] AND
                                               [EM].[IdMedico] = [AM].[IdMedico] AND
											   [EM].[FechaDiagnostico] = [AM].[Fecha]
WHERE ([AM].[Fecha] <= GETDATE()) OR ([AM].[Fecha] IS NULL)
GROUP BY [E].[Enfermedad], [E].[Descripcion], [E].[AnnoDescubrimiento]
GO