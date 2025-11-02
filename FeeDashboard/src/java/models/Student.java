/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package models;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

/**
 *
 * @author V
 */
public class Student {
    String id,name,gender,f_name,m_name,address,contact,dob,email,pass;

    public Student() {
    }

    public Student(String id, String name, String gender, String f_name, String m_name, String address, String contact, String dob, String email, String pass) {
        this.id = id;
        this.name = name;
        this.gender = gender;
        this.f_name = f_name;
        this.m_name = m_name;
        this.address = address;
        this.contact = contact;
        this.dob = dob;
        this.email = email;
        this.pass = pass;
    }

    public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getGender() {
        return gender;
    }

    public void setGender(String gender) {
        this.gender = gender;
    }

    public String getF_name() {
        return f_name;
    }

    public void setF_name(String f_name) {
        this.f_name = f_name;
    }

    public String getM_name() {
        return m_name;
    }

    public void setM_name(String m_name) {
        this.m_name = m_name;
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

    public String getDob() {
        return dob;
    }

    public void setDob(String dob) {
        this.dob = dob;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPass() {
        return pass;
    }

    public void setPass(String pass) {
        this.pass = pass;
    }
    
    public String insertdata()
    {
        String msg="";
        try
        {
            MyLib obj=new MyLib();
            Connection cn=obj.create_connection(); 
            
            String s1=("insert into studentdata values(0,?,?,?,?,?,?,?,?)");
            String s2=("insert into logindata values(?,?,?)");

            PreparedStatement p1=cn.prepareStatement(s1);
            PreparedStatement p2=cn.prepareStatement(s2);
            
            p1.setString(1,name);
            p1.setString(2,gender);
            p1.setString(3,f_name);
            p1.setString(4,m_name);
            p1.setString(5,address);
            p1.setString(6,contact);
            p1.setString(7,dob);
            p1.setString(8, email);

            p2.setString(1, email);
            p2.setString(2,pass);
            p2.setString(3,"Student");

            int a=p1.executeUpdate();
            int b=p2.executeUpdate();

            
            if(a==1 && b==1)
            {
                msg="data saved and login created";
            }
            else if(a==1)
            {
                msg="data saved";

            }
            else if(b==1)
            {
                msg="login created";
            }
            else
            {
                msg="Not data saved and not login created";
            }

        }
        catch(Exception e)
        {
            msg="Error in data saved"+e.getMessage();
        }
        return msg;
    }
    
    public static ArrayList<Student> Showdata()
    {
        ArrayList <Student> lst=new ArrayList<Student>();
        
         try
         {
             
            MyLib obj=new MyLib();
            Connection cn=obj.create_connection();
            String sql="select * from studentdata";
            PreparedStatement p1=cn.prepareStatement(sql);
            ResultSet r1=p1.executeQuery();
            int count=0;
            while(r1.next())
            {
                Student ad=new Student();
                ad.setName(r1.getString("name"));
                ad.setGender(r1.getString("gender"));
                ad.setF_name(r1.getString("fathers_name"));
                ad.setM_name(r1.getString("mothers_name"));
                
                ad.setAddress(r1.getString("address"));
                ad.setContact(r1.getString("contact"));
                ad.setDob(r1.getString("dob"));
                ad.setEmail(r1.getString("email"));
                lst.add(ad);
            }
           
          
         }
         catch(Exception ex)
         {
             System.out.println("Exception"+ex);
         }
       return lst;   
    }
    
    public static Student fetchOne(String email)
    {
        Student ad=null;
        try
        {
            MyLib obj=new MyLib();
            Connection cn=obj.create_connection();
        
            String sql="select * from studentdata where email='"+email+"'";
            PreparedStatement p1=cn.prepareStatement(sql);
                
            ResultSet r1=p1.executeQuery();
            if(r1.next())
            {
               ad=new Student();
                //ad.setAd_name(r1.getString("ad_name"));
                
                ad.setName(r1.getString("name"));
                ad.setGender(r1.getString("gender"));
                ad.setF_name(r1.getString("fathers_name"));
                ad.setM_name(r1.getString("mothers_name"));
                ad.setContact(r1.getString("contact")); 
                ad.setAddress(r1.getString("address"));
                ad.setDob(r1.getString("dob"));
                ad.setEmail(r1.getString("email"));
                ad.setId(r1.getString("id"));
             }
        }
        
        catch(Exception e)
        {
            System.out.println("Error in fetching Student details"+e.getMessage());
        }
        return ad;
        
    }
    
    
    public String EditStudent()
    {
        String msg="";
        try
        {
            MyLib obj=new MyLib();
            Connection cn=obj.create_connection();
            String sql="update studentdata set name=?,address=?,gender=?,fathers_name=?,mothers_name=?,contact=?,dob=? where email=?";
            PreparedStatement p1=cn.prepareStatement(sql);
            p1.setString(1,name);
            p1.setString(2,address);
            p1.setString(3, gender);
            p1.setString(4,f_name);
            p1.setString(5,m_name);
            
            p1.setString(6,contact);
            p1.setString(7,dob);
            p1.setString(8,email);
            
            
            int a=p1.executeUpdate();
            
            if(a==1)
            {
                msg="Student data updated successfully";
            }
            else
            {
                 msg="Unable to update Student data";
            }
            
        }
       
        catch(Exception e)
        {
            msg="Error in Updatedata:"+e.getMessage();
        }
        return msg;
    }
    
    public String DeleteStudent()
    {
        String msg="";
        try
        {
            MyLib obj=new MyLib();
            Connection cn=obj.create_connection();
            String sql="delete from Studentdata where email=?";
            String sql1="delete from logindata where email=?";
            PreparedStatement p1=cn.prepareStatement(sql);
            PreparedStatement p2=cn.prepareStatement(sql1);
            p1.setString(1,email);
            p2.setString(1,email);
            int a=p1.executeUpdate();
            int b=p2.executeUpdate();
            if(a==1 && b==1)
            {
                msg="Student data deleted successfully";
            }
            else
            {
                 msg="Unable to delete Student data";
            }
            
        }
       
        catch(Exception e)
        {
            msg="Error in Delete data:"+e.getMessage();
        }
        return msg;
    }
}
