/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package models;

import static java.lang.System.out;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import models.MyLib;

/**
 *
 * @author V
 */
public class Admin {
    String ad_name,address,contact,email,pass;

    public Admin() {
    }

    public Admin(String ad_name, String address, String contact, String email, String pass) {
        this.ad_name = ad_name;
        this.address = address;
        this.contact = contact;
        this.email = email;
        this.pass = pass;
    }

    public String getPass() {
        return pass;
    }

    public void setPass(String pass) {
        this.pass = pass;
    }

    public String getAd_name() {
        return ad_name;
    }

    public void setAd_name(String ad_name) {
        this.ad_name = ad_name;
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
    
    public String insertdata()
    {
        String msg="";
        try{
            
            MyLib obj=new MyLib();
            Connection cn=obj.create_connection();
            String sql="insert into admindata values(?,?,?,?)";
            String sql1="insert into logindata values(?,?,?)";
            PreparedStatement p1=cn.prepareStatement(sql);
            PreparedStatement p2=cn.prepareStatement(sql1);
            p1.setString(1, ad_name);
            p1.setString(2, address);
            p1.setString(3, contact);
            p1.setString(4, email);
            
            p2.setString(1,email);
            p2.setString(2,pass);
            p2.setString(3,"Admin");
            int a=p1.executeUpdate();
            int b=p2.executeUpdate();
            if(a==1 && b==1)
            {
                msg="Registered successfully. Now you can login for proceed";
            }
            else
            {
                msg="Unable to Register you. please contact to helpdesk";
            }
        }
        catch(Exception e)
        {
            System.out.println("Server issue try after sometime:"+e);
        }
        return msg;
    }
    
    public static ArrayList<Admin> Showdata()
    {
        ArrayList <Admin> lst=new ArrayList<Admin>();
        
         try
         {
             
            MyLib obj=new MyLib();
            Connection cn=obj.create_connection();
            String sql="select * from admindata";
            PreparedStatement p1=cn.prepareStatement(sql);
            ResultSet r1=p1.executeQuery();
            int count=0;
            while(r1.next())
            {
                Admin ad=new Admin();
                ad.setAd_name(r1.getString("ad_name"));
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
    
    public String EditAdmin()
    {
        String msg="";
        try
        {
            MyLib obj=new MyLib();
            Connection cn=obj.create_connection();
            String sql="update admindata set ad_name=?,address=?,contact=? where email=?";
            PreparedStatement p1=cn.prepareStatement(sql);
            p1.setString(1,ad_name);
            p1.setString(2,address);
            p1.setString(3,contact);
            p1.setString(4,email);
            int a=p1.executeUpdate();
            if(a==1)
            {
                msg="Administrator data updated successfully";
            }
            else
            {
                 msg="Unable to update administrator data";
            }
            
        }
       
        catch(Exception e)
        {
            msg="Error in Updatedata:"+e.getMessage();
        }
        return msg;
    }
    
    public static Admin fetchOne(String email)
    {
        Admin ad=null;
        try
        {
            MyLib obj=new MyLib();
            Connection cn=obj.create_connection();
        
            String sql="select * from admindata where email='"+email+"'";
            PreparedStatement p1=cn.prepareStatement(sql);
                
            ResultSet r1=p1.executeQuery();
            if(r1.next())
            {
               ad=new Admin();
                //ad.setAd_name(r1.getString("ad_name"));
                String a=r1.getString("ad_name");
                ad.setAd_name(a);
                System.out.println("a:"+a);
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
    
    public String DeleteAdmin()
    {
        String msg="";
        try
        {
            MyLib obj=new MyLib();
            Connection cn=obj.create_connection();
            String sql="delete from admindata where email=?";
            String sql1="delete from logindata where email=?";
            PreparedStatement p1=cn.prepareStatement(sql);
            PreparedStatement p2=cn.prepareStatement(sql1);
            p1.setString(1,email);
            p2.setString(1,email);
            int a=p1.executeUpdate();
            int b=p2.executeUpdate();
            if(a==1 && b==1)
            {
                msg="Administrator data deleted successfully";
            }
            else
            {
                 msg="Unable to delete administrator data";
            }
            
        }
       
        catch(Exception e)
        {
            msg="Error in Delete data:"+e.getMessage();
        }
        return msg;
    }
}
