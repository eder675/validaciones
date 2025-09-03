using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace validaciones
{
    public partial class Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            UnobtrusiveValidationMode= UnobtrusiveValidationMode.None;
        }

        protected void BtnRegistro_Click(object sender, EventArgs e)
        {
            //validacion correcta
            if (Page.IsValid)
            {
               String nombre = TxtNombre.Text;
                int edad = Convert.ToInt32(TxtEdad.Text);
                String email = TxtCorreo.Text;
               
                LblRegistrar.Text = "!Registro exitoso!<br/>" + "Nombre: " + nombre + "<br/>" + "Edad: " + edad + "<br/>" + "Correo: " + email;
                LblRegistrar.ForeColor = System.Drawing.Color.Green;


            }
           
        }
    }
}