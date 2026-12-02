package vgt.models;

import java.sql.*;
import sparsh.javaee.healix.MyLib;

public class LoginModels
{
    private String email;
    private String password;
    private String usertype;

    public LoginModels()
    {

    }

    public LoginModels(String email,String password)
    {
        this.email=email;
        this.password=password;
    }

    public void setEmail(String email)
    {
        this.email=email;
    }

    public String getEmail()
    {
        return email;
    }

    public void setPassword(String password)
    {
        this.password=password;
    }

    public String getPassword()
    {
        return password;
    }

    public void setUsertype(String usertype)
    {
        this.usertype=usertype;
    }

    public String getUsertype()
    {
        return usertype;
    }

    public boolean checkLogin()
    {
        boolean status=false;

        try
        {
            MyLib obj=new MyLib();
            Connection cn=obj.db_connect();

            String sql=
            "select usertype from logindata where email=? and password=?";

            PreparedStatement p=cn.prepareStatement(sql);

            p.setString(1,email);
            p.setString(2,password);

            ResultSet r=p.executeQuery();

            if(r.next())
            {
                usertype=r.getString("usertype");
                status=true;
            }

            cn.close();
        }
        catch(Exception e)
        {
            System.out.println(e);
        }

        return status;
    }

    
    public boolean changePassword(String oldPassword, String newPassword)
    {
        boolean status = false;

        try
        {
            MyLib obj = new MyLib();
            Connection cn = obj.db_connect();

            String sql =
            "update logindata set password=? where email=? and password=?";

            PreparedStatement p = cn.prepareStatement(sql);

            p.setString(1, newPassword);
            p.setString(2, email);
            p.setString(3, oldPassword);

            int a = p.executeUpdate();

            if(a == 1)
            {
                status = true;
            }

            p.close();
            cn.close();
        }
        catch(Exception e)
        {
            System.out.println(e);
        }

        return status;
    }
}