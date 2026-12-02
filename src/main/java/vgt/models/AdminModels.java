package vgt.models;

import java.sql.*;
import sparsh.javaee.healix.MyLib;
import java.util.ArrayList;

public class AdminModels 
{
    private String admname, address, contact, email, password, conf_password;

    public AdminModels() {
    }

    public AdminModels(String admname, String address, String contact, String email, String password, String conf_password) {
        this.admname = admname;
        this.address = address;
        this.contact = contact;
        this.email = email;
        this.password = password;
        this.conf_password = conf_password;
    }

    public String getAdmname() {
        return admname;
    }

    public void setAdmname(String admname) {
        this.admname = admname;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public String getContact() {
        return contact;
    }

    public void setContact(String contact) {
        this.contact = contact;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getConf_password() {
        return conf_password;
    }

    public void setConf_password(String conf_password) {
        this.conf_password = conf_password;
    }
    
    public int SaveAdmin()
    {
        int a=0;
        try
        {
            MyLib obj=new MyLib();
            Connection cn=obj.db_connect();


            String sql1=
            "insert into admindata values(?,?,?,?)";

            PreparedStatement p1=
            cn.prepareStatement(sql1);

            p1.setString(1,admname);
            p1.setString(2,address);
            p1.setLong(3,Long.parseLong(contact));
            p1.setString(4,email);

            int x=p1.executeUpdate();

            String sql2=
            "insert into logindata values(?,?,?)";

            PreparedStatement p2=
            cn.prepareStatement(sql2);

            p2.setString(1,email);
            p2.setString(2,password);
            p2.setString(3,"admin");

            int y=p2.executeUpdate();
            if(x==1 && y==1) a=1;
        }
        catch(SQLException e)
        {
            System.out.println("Error: "+e);
        }
        return a;
    }
    
    public int updateAdmin()
    {
        int a=0;

        try
        {
            MyLib obj=new MyLib();
            Connection cn=obj.db_connect();

            String sql=
            "update admindata set admname=?, contact=?, address=? where email=?";

            PreparedStatement p=
            cn.prepareStatement(sql);

            p.setString(1,admname);
            p.setLong(2,Long.parseLong(contact));
            p.setString(3,address);
            p.setString(4,email);

            a=p.executeUpdate();

            p.close();
            cn.close();
        }
        catch(Exception e)
        {
            System.out.println("updateAdmin : "+e);
        }

        return a;
    }
    public static AdminModels getAdminByEmail(String email)
    {
        AdminModels ad=null;

        try
        {
            MyLib obj=new MyLib();
            Connection cn=obj.db_connect();

            String sql=
            "select * from admindata where email=?";

            PreparedStatement p=
            cn.prepareStatement(sql);

            p.setString(1,email);

            ResultSet r=p.executeQuery();

            if(r.next())
            {
                ad=new AdminModels();

                ad.setAdmname(r.getString("admname"));
                ad.setAddress(r.getString("address"));
                ad.setContact(r.getString("contact"));
                ad.setEmail(r.getString("email"));
            }

            r.close();
            p.close();
            cn.close();
        }
        catch(Exception e)
        {
            System.out.println("getAdminByEmail : "+e);
        }

            return ad;
    }
    
} 




