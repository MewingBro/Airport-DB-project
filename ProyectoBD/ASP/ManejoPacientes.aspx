<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ManejoPacientes.aspx.cs" Inherits="ProyectoBD.ASP.ManejoPacientes" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <link rel="preconnect" href="https://fonts.gstatic.com" />
    <!--Import Google Icon Font-->
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet" />
    <!-- Compiled and minified CSS -->
    <link rel="stylesheet nofollow" href="https://cdnjs.cloudflare.com/ajax/libs/materialize/1.0.0/css/materialize.min.css" />
    <title>Expediente Médico Hospital ABC</title>
</head>
<body>
    <form id="form1" runat="server">

        <nav>
            <div class="nav-wrapper indigo darken-4">
                <a class="brand-logo center">Consulta Expediente Médico por Paciente</a>
            </div>
        </nav>
        <div style="margin-top: 50px">
            <div class="row">
                <div class="col s6 offset-s9"></div>
                <div class="input-field col s4">
                    <i class="material-icons prefix">person</i>
                    <asp:TextBox ID="txtcedula" type="number" required="True" class="validate" runat="server"></asp:TextBox>
                    <label for="txtcedula">Ingresar la cédula del paciente a consultar</label>
                   <asp:RequiredFieldValidator RequiredFieldValidatorID="user" runat="server" ControlToValidate="txtcedula" ErrorMessage="Debe ingresar un número de identificación" ForeColor="Red" Font-Size="8pt"></asp:RequiredFieldValidator>
                    <br />
                    <br />
                    <asp:LinkButton runat="server" ID="btnconsultar" CssClass="waves-effect waves-light btn indigo darken-4">
                        <i class="material-icons left">search</i>Buscar</asp:LinkButton>
                </div>
            </div>
        </div>
        <br />

        <ul class="collapsible">
            <li>
                <div class="collapsible-header"><i class="material-icons">info</i>Datos del Paciente</div>
                <div class="collapsible-body">
                    <span>
                        <asp:GridView ID="GVExpediente" EmptyDataText="No se encontró ningún paciente con la identificación ingresada."  Class="centered responsive-table" runat="server" AutoGenerateColumns="False" DataKeyNames="Cédula Paciente" DataSourceID="DSExpediente">
                            <Columns>
                                <asp:BoundField DataField="Cédula Paciente" HeaderText="Cédula Paciente" ReadOnly="True" SortExpression="Cédula Paciente" />
                                <asp:BoundField DataField="Tipo Identificación" HeaderText="Tipo Identificación" ReadOnly="True" SortExpression="Tipo Identificación" />
                                <asp:BoundField DataField="Nombre" HeaderText="Nombre" ReadOnly="True" SortExpression="Nombre" />
                                <asp:BoundField DataField="Apellidos" HeaderText="Apellidos" ReadOnly="True" SortExpression="Apellidos" />
                                <asp:BoundField DataField="Nacionalidad" HeaderText="Nacionalidad" ReadOnly="True" SortExpression="Nacionalidad" />
                                <asp:BoundField DataField="Fecha Nacimiento" HeaderText="Fecha Nacimiento" ReadOnly="True" SortExpression="Fecha Nacimiento" DataFormatString="{0:dd/M/yyyy}" />
                                <asp:BoundField DataField="Género" HeaderText="Género" ReadOnly="True" SortExpression="Género" />
                                <asp:BoundField DataField="Estado Civil" HeaderText="Estado Civil" ReadOnly="True" SortExpression="Estado Civil" />
                                <asp:BoundField DataField="Tipo de Atención" HeaderText="Tipo de Atención" ReadOnly="True" SortExpression="Tipo de Atención" />
                                <asp:BoundField DataField="Provincia" HeaderText="Provincia" ReadOnly="True" SortExpression="Provincia" />
                                <asp:BoundField DataField="Cantón" HeaderText="Cantón" ReadOnly="True" SortExpression="Cantón" />
                                <asp:BoundField DataField="Distrito" HeaderText="Distrito" ReadOnly="True" SortExpression="Distrito" />
                                <asp:BoundField DataField="Dirección" HeaderText="Dirección" ReadOnly="True" SortExpression="Dirección" />
                                <asp:BoundField DataField="Correo electrónico paciente" HeaderText="Correo electrónico paciente" ReadOnly="True" SortExpression="Correo electrónico paciente" />
                                <asp:BoundField DataField="Teléfono paciente" HeaderText="Teléfono paciente" ReadOnly="True" SortExpression="Teléfono paciente" />
                            </Columns>
                        </asp:GridView>
                        <asp:SqlDataSource ID="DSExpediente" runat="server" ConnectionString="<%$ ConnectionStrings:HospitalABCConnectionString %>" SelectCommand="ConsultarPacienteExpediente" SelectCommandType="StoredProcedure">
                            <SelectParameters>
                                <asp:ControlParameter ControlID="txtcedula" Name="Cedula" PropertyName="Text" Type="Int32" />
                            </SelectParameters>
                        </asp:SqlDataSource>
                    </span>
                </div>
            </li>
            <li>
                <div class="collapsible-header"><i class="material-icons">local_hospital</i>Historial de Citas Médicas</div>
                <div class="collapsible-body">
                    <asp:GridView ID="GVAgenda" EmptyDataText="No se encontraron citas medicas registradas." runat="server" AutoGenerateColumns="False" DataKeyNames="Consecutivo" DataSourceID="DSAgenda">
                        <Columns>
                            <asp:BoundField DataField="Consecutivo" HeaderText="Consecutivo" InsertVisible="False" ReadOnly="True" SortExpression="Consecutivo" />
                            <asp:BoundField DataField="Médico" HeaderText="Médico" ReadOnly="True" SortExpression="Médico" />
                            <asp:BoundField DataField="Paciente" HeaderText="Paciente" ReadOnly="True" SortExpression="Paciente" />
                            <asp:BoundField DataField="Fecha" HeaderText="Fecha" ReadOnly="True" SortExpression="Fecha" />
                            <asp:BoundField DataField="Hora" HeaderText="Hora" ReadOnly="True" SortExpression="Hora" />
                            <asp:BoundField DataField="Duración" HeaderText="Duración" ReadOnly="True" SortExpression="Duración" />
                            <asp:BoundField DataField="Sucursal" HeaderText="Sucursal" SortExpression="Sucursal" />
                        </Columns>
                    </asp:GridView>
                    <asp:SqlDataSource ID="DSAgenda" runat="server" ConnectionString="<%$ ConnectionStrings:HospitalABCConnectionString %>" SelectCommand="Consultar_Cita" SelectCommandType="StoredProcedure">
                        <SelectParameters>
                            <asp:ControlParameter ControlID="txtcedula" Name="Cedula" PropertyName="Text" Type="Int32" />
                        </SelectParameters>
                    </asp:SqlDataSource>
                </div>
            </li>
            <li>
                <div class="collapsible-header"><i class="material-icons">airline_seat_flat</i>Enfermedades Registradas</div>
                <div class="collapsible-body">
                    <asp:GridView ID="GVEnfermedades" EmptyDataText="El paciente no registra enfermedades." runat="server" AutoGenerateColumns="False" DataKeyNames="Cédula Paciente" DataSourceID="DSEnfermedades">
                        <Columns>
                            <asp:BoundField DataField="Cédula Paciente" HeaderText="Cédula Paciente" ReadOnly="True" SortExpression="Cédula Paciente" />
                            <asp:BoundField DataField="Enfermedades presentadas" HeaderText="Enfermedades presentadas" ReadOnly="True" SortExpression="Enfermedades presentadas" />
                            <asp:BoundField DataField="Fecha diagnosticada" HeaderText="Fecha diagnosticada" ReadOnly="True" SortExpression="Fecha diagnosticada" DataFormatString="{0:dd/M/yyyy}" />
                            <asp:BoundField DataField="Descripción enfermedad" HeaderText="Descripción enfermedad" ReadOnly="True" SortExpression="Descripción enfermedad" />
                            <asp:BoundField DataField="Cédula Médico" HeaderText="Cédula Médico" ReadOnly="True" SortExpression="Cédula Médico" />
                            <asp:BoundField DataField="Tipo Identificación Médico" HeaderText="Tipo Identificación Médico" ReadOnly="True" SortExpression="Tipo Identificación Médico" />
                            <asp:BoundField DataField="Nombre Médico diagnosticador" HeaderText="Nombre Médico diagnosticador" ReadOnly="True" SortExpression="Nombre Médico diagnosticador" />
                            <asp:BoundField DataField="Apellidos Médico diagnosticador" HeaderText="Apellidos Médico diagnosticador" ReadOnly="True" SortExpression="Apellidos Médico diagnosticador" />
                            <asp:BoundField DataField="Especialidad Médico" HeaderText="Especialidad Médico" ReadOnly="True" SortExpression="Especialidad Médico" />
                            <asp:BoundField DataField="Experiencia Médico" HeaderText="Experiencia Médico" ReadOnly="True" SortExpression="Experiencia Médico" />
                            <asp:BoundField DataField="Correo electrónico Médico" HeaderText="Correo electrónico Médico" ReadOnly="True" SortExpression="Correo electrónico Médico" />
                            <asp:BoundField DataField="Teléfono Médico" HeaderText="Teléfono Médico" ReadOnly="True" SortExpression="Teléfono Médico" />
                        </Columns>
                    </asp:GridView>
                    <asp:SqlDataSource ID="DSEnfermedades" runat="server" ConnectionString="<%$ ConnectionStrings:HospitalABCConnectionString %>" SelectCommand="ConsultarEnfermedadesExpediente" SelectCommandType="StoredProcedure">
                        <SelectParameters>
                            <asp:ControlParameter ControlID="txtcedula" Name="Cedula" PropertyName="Text" Type="Int32" />
                        </SelectParameters>
                    </asp:SqlDataSource>
                </div>
            </li>
            <li>
                <div class="collapsible-header"><i class="material-icons">whatshot</i>Medicamentos Recetados</div>
                <div class="collapsible-body">
                    <asp:GridView ID="GVCitas" EmptyDataText="No hay medicamentos recetados." runat="server" AutoGenerateColumns="False" DataKeyNames="Cédula Paciente" DataSourceID="DSCitas">
                        <Columns>
                            <asp:BoundField DataField="Cédula Paciente" HeaderText="Cédula Paciente" ReadOnly="True" SortExpression="Cédula Paciente" />
                            <asp:BoundField DataField="Fecha Cita Médica" HeaderText="Fecha Cita Médica" ReadOnly="True" SortExpression="Fecha Cita Médica" DataFormatString="{0:dd/M/yyyy}" />
                            <asp:BoundField DataField="Hora Cita Médica" HeaderText="Hora Cita Médica" ReadOnly="True" SortExpression="Hora Cita Médica" />
                            <asp:BoundField DataField="Sucursal de la cita" HeaderText="Sucursal de la cita" ReadOnly="True" SortExpression="Sucursal de la cita" />
                            <asp:BoundField DataField="Nombre Médico que atendió" HeaderText="Nombre Médico que atendió" ReadOnly="True" SortExpression="Nombre Médico que atendió" />
                            <asp:BoundField DataField="Apellidos Médico que atendió" HeaderText="Apellidos Médico que atendió" ReadOnly="True" SortExpression="Apellidos Médico que atendió" />
                            <asp:BoundField DataField="Medicamento recetado" HeaderText="Medicamento recetado" ReadOnly="True" SortExpression="Medicamento recetado" />
                            <asp:BoundField DataField="Indicaciones del médico" HeaderText="Indicaciones del médico" ReadOnly="True" SortExpression="Indicaciones del médico" />
                            <asp:BoundField DataField="Fecha prescripión" HeaderText="Fecha prescripión" ReadOnly="True" SortExpression="Fecha prescripión" DataFormatString="{0:dd/M/yyyy}" />
                            <asp:BoundField DataField="Fecha vencimiento" HeaderText="Fecha vencimiento" ReadOnly="True" SortExpression="Fecha vencimiento" DataFormatString="{0:dd/M/yyyy}" />
                            <asp:BoundField DataField="Casa Farmacéutica" HeaderText="Casa Farmacéutica" ReadOnly="True" SortExpression="Casa Farmacéutica" />
                            <asp:BoundField DataField="Descripción Medicamento" HeaderText="Descripción Medicamento" ReadOnly="True" SortExpression="Descripción Medicamento" />
                        </Columns>
                    </asp:GridView>
                    <asp:SqlDataSource ID="DSCitas" runat="server" ConnectionString="<%$ ConnectionStrings:HospitalABCConnectionString %>" SelectCommand="ConsultarCitasExpediente" SelectCommandType="StoredProcedure" UpdateCommand="ConsultarCitasExpediente" UpdateCommandType="StoredProcedure">
                        <SelectParameters>
                            <asp:ControlParameter ControlID="txtcedula" Name="Cedula" PropertyName="Text" Type="Int32" />
                        </SelectParameters>
                        <UpdateParameters>
                            <asp:Parameter Name="Cedula" Type="Int32" />
                        </UpdateParameters>
                    </asp:SqlDataSource>
                </div>
            </li>
        </ul>


        <footer class="page-footer  indigo darken-3" style="margin-top: 150px">
            <div class="container">
                <div class="row">
                    <div class="col l6 s12">
                        <h5 class="white-text">Proyecto Final Base de Datos</h5>
                        <p class="grey-text text-lighten-4">Ésta página se puede utilizar para consultar el expediente medico de los pacientes registrados en la base de datos de HospitalABC.</p>
                    </div>
                    <div class="col l4 offset-l2 s12">
                        <h5 class="white-text">Estudiantes:</h5>
                        <ul>
                            <li><a class="grey-text text-lighten-3">Daniel José Carmiol Gómez</a></li>
                            <li><a class="grey-text text-lighten-3">Danny Matarrita Solís</a></li>
                            <li><a class="grey-text text-lighten-3">Johery Josue Zamora Bravo</a></li>
                            <li><a class="grey-text text-lighten-3">Leonardo Solera Ovares</a></li>
                        </ul>
                    </div>
                </div>
            </div>
            <div class="footer-copyright indigo darken-4">
                <div class="container">
                    Powered By Materialize Framework
            <a class="grey-text text-lighten-4 right" href="https://materializecss.com/">Ir al sitio</a>
                </div>
            </div>
        </footer>
    </form>
    <!-- Compiled and minified JavaScript -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/materialize/1.0.0/js/materialize.min.js"></script>
    <script>M.AutoInit();</script>
</body>
</html>
