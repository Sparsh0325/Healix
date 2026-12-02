package vgt.models;

import java.sql.*;
import java.util.ArrayList;
import sparsh.javaee.healix.MyLib;

public class DoctorModels
{
    private String doctor_id;
    private String doctor_name;
    private String speciality;
    private String qualification;
    private String experience;
    private String open_timing;
    private String close_timing;
    private String email_of_hospital;
    private String contact;
    private String email;
    private String password;
    private String conf_password;

    private int monday;
    private int tuesday;
    private int wednesday;
    private int thursday;
    private int friday;
    private int saturday;
    private int sunday;

    public DoctorModels()
    {
    }

    public DoctorModels(String doctor_id,String doctor_name,String speciality,
            String qualification,String experience,String open_timing,
            String close_timing,String email_of_hospital,String contact,
            String email,String password,String conf_password,
            int monday,int tuesday,int wednesday,
            int thursday,int friday,int saturday,int sunday)
    {
        this.doctor_id=doctor_id;
        this.doctor_name=doctor_name;
        this.speciality=speciality;
        this.qualification=qualification;
        this.experience=experience;
        this.open_timing=open_timing;
        this.close_timing=close_timing;
        this.email_of_hospital=email_of_hospital;
        this.contact=contact;
        this.email=email;
        this.password=password;
        this.conf_password=conf_password;

        this.monday=monday;
        this.tuesday=tuesday;
        this.wednesday=wednesday;
        this.thursday=thursday;
        this.friday=friday;
        this.saturday=saturday;
        this.sunday=sunday;
    }

    public String getDoctor_id()
    {
        return doctor_id;
    }

    public void setDoctor_id(String doctor_id)
    {
        this.doctor_id=doctor_id;
    }

    public String getDoctor_name()
    {
        return doctor_name;
    }

    public void setDoctor_name(String doctor_name)
    {
        this.doctor_name=doctor_name;
    }

    public String getSpeciality()
    {
        return speciality;
    }

    public void setSpeciality(String speciality)
    {
        this.speciality=speciality;
    }

    public String getQualification()
    {
        return qualification;
    }

    public void setQualification(String qualification)
    {
        this.qualification=qualification;
    }

    public String getExperience()
    {
        return experience;
    }

    public void setExperience(String experience)
    {
        this.experience=experience;
    }

    public String getOpen_timing()
    {
        return open_timing;
    }

    public void setOpen_timing(String open_timing)
    {
        this.open_timing=open_timing;
    }

    public String getClose_timing()
    {
        return close_timing;
    }

    public void setClose_timing(String close_timing)
    {
        this.close_timing=close_timing;
    }

    public String getEmail_of_hospital()
    {
        return email_of_hospital;
    }

    public void setEmail_of_hospital(String email_of_hospital)
    {
        this.email_of_hospital=email_of_hospital;
    }

    public String getContact()
    {
        return contact;
    }

    public void setContact(String contact)
    {
        this.contact=contact;
    }

    public String getEmail()
    {
        return email;
    }

    public void setEmail(String email)
    {
        this.email=email;
    }

    public String getPassword()
    {
        return password;
    }

    public void setPassword(String password)
    {
        this.password=password;
    }

    public String getConf_password()
    {
        return conf_password;
    }

    public void setConf_password(String conf_password)
    {
        this.conf_password=conf_password;
    }

    public int getMonday()
    {
        return monday;
    }

    public void setMonday(int monday)
    {
        this.monday=monday;
    }

    public int getTuesday()
    {
        return tuesday;
    }

    public void setTuesday(int tuesday)
    {
        this.tuesday=tuesday;
    }

    public int getWednesday()
    {
        return wednesday;
    }

    public void setWednesday(int wednesday)
    {
        this.wednesday=wednesday;
    }

    public int getThursday()
    {
        return thursday;
    }

    public void setThursday(int thursday)
    {
        this.thursday=thursday;
    }

    public int getFriday()
    {
        return friday;
    }

    public void setFriday(int friday)
    {
        this.friday=friday;
    }

    public int getSaturday()
    {
        return saturday;
    }

    public void setSaturday(int saturday)
    {
        this.saturday=saturday;
    }

    public int getSunday()
    {
        return sunday;
    }

    public void setSunday(int sunday)
    {
        this.sunday=sunday;
    }

    
    
    public int SaveDoctor()
    {
        int a=0;

        try
        {
            if(!password.equals(conf_password))
            {
                return 0;
            }

            MyLib obj=new MyLib();
            Connection cn=obj.db_connect();

            String sql1="insert into doctordata values(?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)";
            
            
            
            PreparedStatement p1=cn.prepareStatement(sql1);
            
            p1.setString(1,email);
            p1.setInt(2, 0);
            p1.setString(3,doctor_name);
            p1.setString(4,speciality);
            p1.setString(5,qualification);
            p1.setString(6,experience);
            p1.setString(7,open_timing);
            p1.setString(8,close_timing);
            p1.setString(9,email_of_hospital);
            p1.setString(10,contact);
            
            p1.setInt(11,monday);
            p1.setInt(12,tuesday);
            p1.setInt(13,wednesday);
            p1.setInt(14,thursday);
            p1.setInt(15,friday);
            p1.setInt(16,saturday);
            p1.setInt(17,sunday);

            
            int x=p1.executeUpdate();

            String sql2="insert into logindata values(?,?,?)";

            PreparedStatement p2=cn.prepareStatement(sql2);

            p2.setString(1,email);
            p2.setString(2,password);
            p2.setString(3,"doctor");

            int y=p2.executeUpdate();

            if(x==1 && y==1)
            {
                a=1;
            }

            p1.close();
            p2.close();
            cn.close();
        }
        catch(Exception e)
        {
            System.out.println("SaveDoctor : "+e);
        }

        return a;
    }
    
    
    
    public int UpdateDoctor()
    {
        int a=0;
        try
        {
            MyLib obj= new MyLib();
            Connection cn = obj.db_connect();
            
            String s1="update doctordata set doctor_name=?, speciality=?, qualification=?, experience=?, open_timing=?, close_timing=?, contact=?, monday=?, tuesday=?, wednesday=?, thursday=?, friday=?, saturday=?, sunday=? where doctor_id=?";
            String s2="update logindata set password=? where email=?";
            
            PreparedStatement p1= cn.prepareStatement(s1);
            PreparedStatement p2= cn.prepareStatement(s2);
            
            p1.setString(1, doctor_name);
            p1.setString(2, speciality);
            p1.setString(3, qualification);
            p1.setString(4, experience);
            p1.setString(5, open_timing);
            p1.setString(6, close_timing);
            p1.setString(7, contact);
            p1.setInt(8, monday);
            p1.setInt(9, tuesday);
            p1.setInt(10, wednesday);
            p1.setInt(11, thursday);
            p1.setInt(12, friday);
            p1.setInt(13, saturday);
            p1.setInt(14, sunday);
            p1.setString(15, doctor_id);
            
            p2.setString(1, password);
            p2.setString(2, email);
            
            int x= p1.executeUpdate();
            int y= p2.executeUpdate();
            
            if(x==1 && y==1) a=1;
        }
        catch(Exception e)
        {
            System.out.println("Error: "+e);
        }
        return a;
    }
    
    
    public int DeleteDoctor()
    {
        int a=0;

        try
        {
            MyLib obj=new MyLib();
            Connection cn=obj.db_connect();

            String sql1=
            "delete from doctordata where doctor_id=?";

            PreparedStatement p1=
            cn.prepareStatement(sql1);

            p1.setString(1,doctor_id);

            int x=p1.executeUpdate();

            String sql2=
            "delete from logindata where email=?";

            PreparedStatement p2=
            cn.prepareStatement(sql2);

            p2.setString(1,email);

            p2.executeUpdate();

            if(x==1)
            {
                a=1;
            }

            p1.close();
            p2.close();
            cn.close();
        }
        catch(Exception e)
        {
            System.out.println("DeleteDoctor : "+e);
        }

        return a;
    }

    public static ArrayList<DoctorModels> getDoctors()
    {
        ArrayList<DoctorModels> data = new ArrayList<>();

        try
        {
            MyLib obj = new MyLib();
            Connection cn = obj.db_connect();

            String sql = "select * from doctordata";

            PreparedStatement p = cn.prepareStatement(sql);

            ResultSet r = p.executeQuery();

            while(r.next())
            {
                DoctorModels doc = new DoctorModels();

                doc.setDoctor_id(r.getString("doctor_id"));
                doc.setDoctor_name(r.getString("doctor_name"));
                doc.setSpeciality(r.getString("speciality"));
                doc.setQualification(r.getString("qualification"));
                doc.setExperience(r.getString("experience"));
                doc.setOpen_timing(r.getString("open_timing"));
                doc.setClose_timing(r.getString("close_timing"));
                doc.setEmail_of_hospital(r.getString("email_of_hospital"));
                doc.setContact(r.getString("contact"));
                doc.setEmail(r.getString("email"));

                doc.setMonday(r.getInt("monday"));
                doc.setTuesday(r.getInt("tuesday"));
                doc.setWednesday(r.getInt("wednesday"));
                doc.setThursday(r.getInt("thursday"));
                doc.setFriday(r.getInt("friday"));
                doc.setSaturday(r.getInt("saturday"));
                doc.setSunday(r.getInt("sunday"));

                data.add(doc);
            }

            r.close();
            p.close();
            cn.close();
        }
        catch(Exception e)
        {
            System.out.println("getDoctors : " + e);
        }

        return data;
    }

    public static DoctorModels getDoctorById(String doctor_id)
    {
        DoctorModels doc = null;

        try
        {
            MyLib obj = new MyLib();
            Connection cn = obj.db_connect();

            String sql =
            "select * from doctordata where doctor_id=?";

            PreparedStatement p = cn.prepareStatement(sql);

            p.setString(1, doctor_id);

            ResultSet r = p.executeQuery();

            if(r.next())
            {
                doc = new DoctorModels();

                doc.setDoctor_id(r.getString("doctor_id"));
                doc.setDoctor_name(r.getString("doctor_name"));
                doc.setSpeciality(r.getString("speciality"));
                doc.setQualification(r.getString("qualification"));
                doc.setExperience(r.getString("experience"));
                doc.setOpen_timing(r.getString("open_timing"));
                doc.setClose_timing(r.getString("close_timing"));
                doc.setEmail_of_hospital(r.getString("email_of_hospital"));
                doc.setContact(r.getString("contact"));
                doc.setEmail(r.getString("email"));

                doc.setMonday(r.getInt("monday"));
                doc.setTuesday(r.getInt("tuesday"));
                doc.setWednesday(r.getInt("wednesday"));
                doc.setThursday(r.getInt("thursday"));
                doc.setFriday(r.getInt("friday"));
                doc.setSaturday(r.getInt("saturday"));
                doc.setSunday(r.getInt("sunday"));
            }

            r.close();
            p.close();
            cn.close();
        }
        catch(Exception e)
        {
            System.out.println("getDoctorById : " + e);
        }

        return doc;
    }


    public static ArrayList<DoctorModels> getDoctorsByHospital(String email_of_hospital)
    {
        ArrayList<DoctorModels> data = new ArrayList<>();

        try
        {
            MyLib obj = new MyLib();
            Connection cn = obj.db_connect();

            String sql ="select * from doctordata where email_of_hospital=?";
            
            PreparedStatement p = cn.prepareStatement(sql);
            
            p.setString(1, email_of_hospital);

            ResultSet r = p.executeQuery();
            
            while(r.next())
            {
                DoctorModels doc = new DoctorModels();

                doc.setEmail(r.getString("email"));
                doc.setDoctor_id(r.getString("doctor_id"));
                doc.setDoctor_name(r.getString("doctor_name"));
                doc.setSpeciality(r.getString("speciality"));
                doc.setQualification(r.getString("qualification"));
                doc.setExperience(r.getString("experience"));
                doc.setOpen_timing(r.getString("open_timing"));
                doc.setClose_timing(r.getString("close_timing"));
                doc.setEmail_of_hospital(r.getString("email_of_hospital"));
                doc.setContact(r.getString("contact"));
                

                doc.setMonday(r.getInt("monday"));
                doc.setTuesday(r.getInt("tuesday"));
                doc.setWednesday(r.getInt("wednesday"));
                doc.setThursday(r.getInt("thursday"));
                doc.setFriday(r.getInt("friday"));
                doc.setSaturday(r.getInt("saturday"));
                doc.setSunday(r.getInt("sunday"));

                
                data.add(doc);
            }

            r.close();
            p.close();
            cn.close();
        }
        catch(Exception e)
        {
            System.out.println("getDoctorsByHospital : " + e);
        }

        return data;
    }
    
    //running in DoctorHome
    public static DoctorModels getDoctorByEmail(String email)
    {
        DoctorModels ad=null;

        try
        {
            MyLib obj=new MyLib();
            Connection cn=obj.db_connect();

            String sql=
            "select * from doctordata where email=?";

            PreparedStatement p=cn.prepareStatement(sql);
            p.setString(1,email);

            ResultSet r=p.executeQuery();

            if(r.next())
            {
                ad = new DoctorModels();

                ad.setDoctor_id(r.getString("doctor_id"));
                ad.setDoctor_name(r.getString("doctor_name"));
                ad.setSpeciality(r.getString("speciality"));
                ad.setQualification(r.getString("qualification"));
                ad.setExperience(r.getString("experience"));
                ad.setOpen_timing(r.getString("open_timing"));
                ad.setClose_timing(r.getString("close_timing"));
                ad.setEmail_of_hospital(r.getString("email_of_hospital"));
                ad.setContact(r.getString("contact"));
                ad.setEmail(r.getString("email"));

                ad.setMonday(r.getInt("monday"));
                ad.setTuesday(r.getInt("tuesday"));
                ad.setWednesday(r.getInt("wednesday"));
                ad.setThursday(r.getInt("thursday"));
                ad.setFriday(r.getInt("friday"));
                ad.setSaturday(r.getInt("saturday"));
                ad.setSunday(r.getInt("sunday"));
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
    
    public static ArrayList<DoctorModels> searchDoctors(
    String hospitalEmail,
    String search)
    {
        ArrayList<DoctorModels> list=
        new ArrayList<>();

        try
        {
            MyLib obj=new MyLib();
            Connection cn=obj.db_connect();

            String sql=
            "select * from doctordata "
            + "where email_of_hospital=? "
            + "and (doctor_name like ? "
            + "or speciality like ?)";

            PreparedStatement ps=
            cn.prepareStatement(sql);

            ps.setString(1,hospitalEmail);
            ps.setString(2,"%"+search+"%");
            ps.setString(3,"%"+search+"%");

            ResultSet rs=
            ps.executeQuery();

            while(rs.next())
            {
                DoctorModels d=
                new DoctorModels();

                d.setDoctor_id(rs.getString("doctor_id"));
                d.setDoctor_name(rs.getString("doctor_name"));
                d.setSpeciality(rs.getString("speciality"));
                d.setQualification(rs.getString("qualification"));
                d.setExperience(rs.getString("experience"));
                d.setOpen_timing(rs.getString("open_timing"));
                d.setClose_timing(rs.getString("close_timing"));
                d.setContact(rs.getString("contact"));
                d.setEmail(rs.getString("email"));

                d.setMonday(rs.getInt("monday"));
                d.setTuesday(rs.getInt("tuesday"));
                d.setWednesday(rs.getInt("wednesday"));
                d.setThursday(rs.getInt("thursday"));
                d.setFriday(rs.getInt("friday"));
                d.setSaturday(rs.getInt("saturday"));
                d.setSunday(rs.getInt("sunday"));

                list.add(d);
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