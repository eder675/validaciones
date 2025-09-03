<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="validaciones.Default" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <asp:Label ID="Lbltitulo" runat="server" Text="Formularios con validaciones"></asp:Label>
            <br />
            <asp:Label ID="LblNombre" runat="server" Text="Nombre"></asp:Label>
            <asp:TextBox ID="TxtNombre" runat="server"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvNombre" runat="server" ControlToValidate="TxtNombre" ErrorMessage="El campo no puede quedar vacio"></asp:RequiredFieldValidator>
            <br />
            <asp:Label ID="LblEdad" runat="server" Text="Edad"></asp:Label>
            <asp:TextBox ID="TxtEdad" runat="server"></asp:TextBox>
            <asp:RangeValidator ID="rvEdad" runat="server" ControlToValidate="TxtEdad" ErrorMessage="edad no compatible" MaximumValue="60" MinimumValue="18" Type="Integer"></asp:RangeValidator>
            <asp:RequiredFieldValidator ID="rfvEdad" runat="server" ControlToValidate="TxtEdad" ErrorMessage="campo vacio"></asp:RequiredFieldValidator>
            <br />
            <asp:Label ID="Lblcorreo" runat="server" Text="Correo"></asp:Label>
            <asp:TextBox ID="TxtCorreo" runat="server"></asp:TextBox>
            <asp:RegularExpressionValidator ID="revCorreo" runat="server" ControlToValidate="TxtCorreo" ErrorMessage="formato de correo no correcto" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"></asp:RegularExpressionValidator>
            <br />
            <asp:Button ID="BtnRegistro" runat="server" OnClick="BtnRegistro_Click" Text="Registrar " />
            <br />
            <asp:Label ID="LblRegistrar" runat="server"></asp:Label>
            <asp:ValidationSummary ID="ValidationSummary1" runat="server" />
        </div>
    </form>
</body>
</html>
