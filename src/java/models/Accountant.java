/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package models;

import java.sql.*;
import java.util.ArrayList;

/**
 *
 * @author V
 */
public class Accountant {
    String ac_name,address,contact,email,pass,cpass;

    public Accountant() {
    }

    public Accountant(String ac_name, String address, String contact, String email, String pass, String cpass) {
        this.ac_name = ac_name;
        this.address = address;
        this.contact = contact;
        this.email = email;
        this.pass = pass;
        this.cpass = cpass;
    }

    public String getCpass() {
        return cpass;
    }

    public void setCpass(String cpass) {
        this.cpass = cpass;
    }

    

    

    public String getAc_name() {
        return ac_name;
    }

    public void setAc_name(String ac_name) {
        this.ac_name = ac_name;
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
            
            String s1=("insert into accountantdata values(?,?,?,?)");
            String s2=("insert into logindata values(?,?,?)");

            PreparedStatement p1=cn.prepareStatement(s1);
            PreparedStatement p2=cn.prepareStatement(s2);

            p1.setString(1,ac_name);
            
            p1.setString(2,address);
            p1.setString(3,contact);
            p1.setString(4, email);

            p2.setString(1, email);
            p2.setString(2,pass);
            p2.setString(3,"Accountant");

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
    
    public static Accountant fetchOne(String email)
    {
        Accountant ad=null;
        try
        {
            MyLib obj=new MyLib();
            Connection cn=obj.create_connection();
        
            String sql="select * from accountantdata where email='"+email+"'";
            PreparedStatement p1=cn.prepareStatement(sql);
                
            ResultSet r1=p1.executeQuery();
            if(r1.next())
            {
               ad=new Accountant();
                //ad.setAd_name(r1.getString("ad_name"));
                String a=r1.getString("ac_name");
                ad.setAc_name(a);
                ad.setContact(r1.getString("contact")); 
                ad.setAddress(r1.getString("address"));
                ad.setEmail(r1.getString("email"));
             }
        }
        
        catch(Exception e)
        {
            System.out.println("Error in fetching administrator details"+e.getMessage());
        }
        return ad;
        
    }
    
    public String EditAccountant()
    {
        String msg="";
        try
        {
            MyLib obj=new MyLib();
            Connection cn=obj.create_connection();
            String sql="update accountantdata set ac_name=?,address=?,contact=? where email=?";
            PreparedStatement p1=cn.prepareStatement(sql);
            p1.setString(1,ac_name);
            p1.setString(2,address);
            p1.setString(3,contact);
            p1.setString(4,email);
            int a=p1.executeUpdate();
            if(a==1)
            {
                msg="Accountant data updated successfully";
            }
            else
            {
                 msg="Unable to update Accountant data";
            }
            
        }
       
        catch(Exception e)
        {
            msg="Error in Updatedata:"+e.getMessage();
        }
        return msg;
    }
    
    public static ArrayList<Accountant> Showdata()
    {
        ArrayList <Accountant> lst=new ArrayList<Accountant>();
        
         try
         {
             
            MyLib obj=new MyLib();
            Connection cn=obj.create_connection();
            String sql="select * from accountantdata";
            PreparedStatement p1=cn.prepareStatement(sql);
            ResultSet r1=p1.executeQuery();
            int count=0;
            while(r1.next())
            {
                Accountant ad=new Accountant();
                ad.setAc_name(r1.getString("ac_name"));
                ad.setAddress(r1.getString("address"));
                ad.setContact(r1.getString("contact"));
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
    
    public String DeleteAccountant()
    {
        String msg="";
        try
        {
            MyLib obj=new MyLib();
            Connection cn=obj.create_connection();
            String sql="delete from Accountantdata where email=?";
            String sql1="delete from logindata where email=?";
            PreparedStatement p1=cn.prepareStatement(sql);
            PreparedStatement p2=cn.prepareStatement(sql1);
            p1.setString(1,email);
            p2.setString(1,email);
            int a=p1.executeUpdate();
            int b=p2.executeUpdate();
            if(a==1 && b==1)
            {
                msg="Accountant data deleted successfully";
            }
            else
            {
                 msg="Unable to delete Accountant data";
            }
            
        }
       
        catch(Exception e)
        {
            msg="Error in Delete data:"+e.getMessage();
        }
        return msg;
    }
    
    public String ChangePass(String e1)
    {
        String msg="";
        try
        {
            MyLib obj=new MyLib();
            Connection cn=obj.create_connection();
            String sql="update logindata set pass=? where email='"+e1+"'and pass='"+pass+"'";
            PreparedStatement p1=cn.prepareStatement(sql);
            p1.setString(1,cpass);
            int a=p1.executeUpdate();
            if(a==1)
            {
                msg="Password changed successfully";
            }
            else
            {
                 msg="Unable to update password";
            }
            
        }
       
        catch(Exception e)
        {
            msg="Error in change password:"+e.getMessage();
        }
        return msg;
    }
    
}
