package vgt.models;

import java.sql.*;
import java.time.LocalTime;
import sparsh.javaee.healix.MyLib;
import java.util.ArrayList;

public class HospitalModels {
    private String hospital_id,hosp_name, address,contact , email,type, open_timing, close_timing , year_of_trust,password,conf_password;    

    public HospitalModels() {
    }

    public HospitalModels(String hospital_id, String hosp_name, String address, String contact, String email, String type, String open_timing, String close_timing, String year_of_trust, String password, String conf_password) {
        this.hospital_id = hospital_id;
        this.hosp_name = hosp_name;
        this.address = address;
        this.contact = contact;
        this.email = email;
        this.type = type;
        this.open_timing = open_timing;
        this.close_timing = close_timing;
        this.year_of_trust = year_of_trust;
        this.password = password;
        this.conf_password = conf_password;
    }

    public String getHospital_id() {
        return hospital_id;
    }

    public void setHospital_id(String hospital_id) {
        this.hospital_id = hospital_id;
    }

    public String getHosp_name() {
        return hosp_name;
    }

    public void setHosp_name(String hosp_name) {
        this.hosp_name = hosp_name;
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

    public String getType() {
        return type;
    }

    public void setType(String type) {
        this.type = type;
    }

    public String getOpen_timing() {
        return open_timing;
    }

    public void setOpen_timing(String open_timing) {
        this.open_timing = open_timing;
    }

    public String getClose_timing() {
        return close_timing;
    }

    public void setClose_timing(String close_timing) {
        this.close_timing = close_timing;
    }

    public String getYear_of_trust() {
        return year_of_trust;
    }

    public void setYear_of_trust(String year_of_trust) {
        this.year_of_trust = year_of_trust;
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

    
    
    public int SaveHospital()
    {
        int a = 0;

        try
        {
            if(!password.equals(conf_password))
            {
                return 0;
            }

            MyLib obj = new MyLib();
            Connection cn = obj.db_connect();

            String sql1 ="insert into hospitaldata values(?,?,?,?,?,?,?,?,?)";
            
            PreparedStatement p1= cn.prepareStatement(sql1);
            
            p1.setInt(1, 0);
            p1.setString(2, hosp_name);
            p1.setString(3, address);
            p1.setString(4, contact);
            p1.setString(5, email);
            p1.setString(6, type);
            p1.setString(7, open_timing);
            p1.setString(8, close_timing);
            p1.setString(9, year_of_trust);

            int x = p1.executeUpdate();

            String sql2 =
            "insert into logindata values(?,?,?)";

            PreparedStatement p2 = cn.prepareStatement(sql2);

            p2.setString(1, email);
            p2.setString(2, password);
            p2.setString(3, "hospital");

            int y = p2.executeUpdate();

            if(x == 1 && y == 1)
            {
                a = 1;
            }
        }
        catch(Exception e)
        {
            e.printStackTrace();
        }

        return a;
    }
    public int UpdateHospital()
    {
        int a = 0;

        try
        {
            MyLib obj = new MyLib();
            Connection cn = obj.db_connect();

            String sql =
            "update hospitaldata set hosp_name=?, address=?, contact=?, email=?, type=?, open_timing=?, close_timing=?, year_of_trust=? where hospital_id=?";
            
            String sql2= "update logindata set password=? where email=?";
            
            PreparedStatement p = cn.prepareStatement(sql);
            PreparedStatement p1 = cn.prepareStatement(sql2);

            p.setString(1, hosp_name);
            p.setString(2, address);
            p.setString(3, contact);
            p.setString(4, email);
            p.setString(5, type);
            p.setString(6, open_timing);
            p.setString(7, close_timing);
            p.setString(8, year_of_trust);
            p.setString(9, hospital_id);
            
            p1.setString(1, password);
            p1.setString(2, email);

            int x = p.executeUpdate();
            int y= p1.executeUpdate();
            
            if(x==1 && y==1) a=1;
        }
        catch(Exception e)
        {
            System.out.println("UpdateHospital : " + e);
        }

        return a;
    }
    
    public int DeleteHospital()
{
    int a=0;

    try
    {
        MyLib obj=new MyLib();

        Connection cn=obj.db_connect();

        String sql1="delete from hospitaldata where hospital_id=?";

        PreparedStatement p1=cn.prepareStatement(sql1);

        p1.setString(1,hospital_id);

        int x=p1.executeUpdate();

        String sql2="delete from logindata where email=?";

        PreparedStatement p2=cn.prepareStatement(sql2);

        p2.setString(1,email);

        int y=p2.executeUpdate();

        if(x==1 && y==1)
        {
            a=1;
        }
    }
    catch(Exception e)
    {
        System.out.println("DeleteHospital : "+e);
    }

    return a;
}
    
    public static HospitalModels getHospitalById(String hospital_id, String email)
    {
        HospitalModels ow=null;

    try
    {
        MyLib obj=new MyLib();
        Connection cn=obj.db_connect();

        String sql="select * from hospitaldata where hospital_id=?";
        String sql2="select password from logindata where email=?";

        PreparedStatement p=cn.prepareStatement(sql);
        PreparedStatement p1= cn.prepareStatement(sql2);
        p.setString(1, hospital_id);
        p1.setString(1, email);
        

        ResultSet r=p.executeQuery();
        ResultSet r1= p1.executeQuery();

        if(r.next() && r1.next())
        {
            ow=new HospitalModels();

            ow.setHosp_name(r.getString("hosp_name"));
            ow.setAddress(r.getString("address"));
            ow.setContact(r.getString("contact"));
            ow.setEmail(r.getString("email"));
            ow.setType(r.getString("type"));
            ow.setOpen_timing(r.getString("open_timing"));
            ow.setClose_timing(r.getString("close_timing"));
            ow.setYear_of_trust(r.getString("year_of_trust"));
            ow.setPassword(r1.getString("password"));
        }
    }
    catch(Exception e)
    {
        System.out.println("getHospitalById : "+e);
    }

        return ow;
    }

    public static ArrayList<HospitalModels> getHospitals()
    {
        ArrayList<HospitalModels> data = new ArrayList<>();

        try
        {
            MyLib obj = new MyLib();
            Connection cn = obj.db_connect();

            String sql = "select * from hospitaldata";

            PreparedStatement p = cn.prepareStatement(sql);

            
            ResultSet r = p.executeQuery();

            while(r.next())
            {
                HospitalModels hos = new HospitalModels();

                hos.setHospital_id(r.getString("hospital_id"));
                hos.setHosp_name(r.getString("hosp_name"));
                hos.setAddress(r.getString("address"));
                hos.setContact(r.getString("contact"));
                hos.setEmail(r.getString("email"));
                hos.setType(r.getString("type"));
                hos.setOpen_timing(r.getString("open_timing"));
                hos.setClose_timing(r.getString("close_timing"));
                hos.setYear_of_trust(r.getString("year_of_trust"));

                data.add(hos);
            }

            r.close();
            p.close();
            cn.close();
        }
        catch(Exception e)
        {
            System.out.println(e);
        }

        return data;
    }
    
    public static HospitalModels getHospitalByEmail(String email)
    {
        HospitalModels hospital = null;

        try
        {
            MyLib obj = new MyLib();
            Connection cn = obj.db_connect();

            String sql = "select * from hospitaldata where email=?";

            PreparedStatement p = cn.prepareStatement(sql);
            p.setString(1, email);

            ResultSet r = p.executeQuery();

            if(r.next())
            {
                hospital = new HospitalModels();

                hospital.setHospital_id(r.getString("hospital_id"));
                hospital.setHosp_name(r.getString("hosp_name"));
                hospital.setAddress(r.getString("address"));
                hospital.setContact(r.getString("contact"));
                hospital.setEmail(r.getString("email"));
                hospital.setType(r.getString("type"));
                hospital.setOpen_timing(r.getString("open_timing"));
                hospital.setClose_timing(r.getString("close_timing"));
                hospital.setYear_of_trust(r.getString("year_of_trust"));
            }

            r.close();
            p.close();
            cn.close();
        }
        catch(Exception e)
        {
            System.out.println("getHospitalByEmail : " + e);
        }

        return hospital;
    }
    
    public static ArrayList<HospitalModels> searchHospitals(String search)
{
    ArrayList<HospitalModels> list=
    new ArrayList<>();

    try
    {
        MyLib obj=new MyLib();
        Connection cn=obj.db_connect();

        String sql=
        "select * from hospitaldata "
        +"where hosp_name like ? "
        +"or type like ? "
        +"or address like ?";

        PreparedStatement ps=
        cn.prepareStatement(sql);

        ps.setString(1,"%"+search+"%");
        ps.setString(2,"%"+search+"%");
        ps.setString(3,"%"+search+"%");

        ResultSet rs=ps.executeQuery();

        while(rs.next())
        {
            HospitalModels h=
            new HospitalModels();

            h.setHospital_id(rs.getString("hospital_id"));
            h.setHosp_name(rs.getString("hosp_name"));
            h.setAddress(rs.getString("address"));
            h.setContact(rs.getString("contact"));
            h.setEmail(rs.getString("email"));
            h.setType(rs.getString("type"));
            h.setOpen_timing(rs.getString("open_timing"));
            h.setClose_timing(rs.getString("close_timing"));
            h.setYear_of_trust(rs.getString("year_of_trust"));

            list.add(h);
        }

        rs.close();
        ps.close();
        cn.close();
    }
    catch(Exception e)
    {
        System.out.println(e);
    }

    return list;
}
}


