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
public class Course {
 String c_id,c_name,fee,join_date,st_id,t_id,amount,dep_date,payment_date,name;

    public Course() {
    }

    public Course(String c_id, String c_name, String fee, String join_date, String st_id, String t_id, String amount, String dep_date, String payment_date, String name) {
        this.c_id = c_id;
        this.c_name = c_name;
        this.fee = fee;
        this.join_date = join_date;
        this.st_id = st_id;
        this.t_id = t_id;
        this.amount = amount;
        this.dep_date = dep_date;
        this.payment_date = payment_date;
        this.name = name;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    

    
    public String getC_id() {
        return c_id;
    }

    public void setC_id(String c_id) {
        this.c_id = c_id;
    }

    public String getC_name() {
        return c_name;
    }

    public void setC_name(String c_name) {
        this.c_name = c_name;
    }

    public String getFee() {
        return fee;
    }

    public void setFee(String fee) {
        this.fee = fee;
    }

    public String getJoin_date() {
        return join_date;
    }

    public void setJoin_date(String join_date) {
        this.join_date = join_date;
    }

    public String getSt_id() {
        return st_id;
    }

    public void setSt_id(String st_id) {
        this.st_id = st_id;
    }

    public String getT_id() {
        return t_id;
    }

    public void setT_id(String t_id) {
        this.t_id = t_id;
    }

    public String getAmount() {
        return amount;
    }

    public void setAmount(String amount) {
        this.amount = amount;
    }

    public String getDep_date() {
        return dep_date;
    }

    public void setDep_date(String dep_date) {
        this.dep_date = dep_date;
    }

    public String getPayment_date() {
        return payment_date;
    }

    public void setPayment_date(String payment_date) {
        this.payment_date = payment_date;
    }
 
    
    
    public static ArrayList<Course> TransactionData()
    {
        ArrayList <Course> lst=new ArrayList<Course>();
        
         try
         {
             
            MyLib obj=new MyLib();
            Connection cn=obj.create_connection();
            String sql="select * from transactiondata";
            PreparedStatement p1=cn.prepareStatement(sql);
            ResultSet r1=p1.executeQuery();
            int count=0;
            while(r1.next())
            {
                Course ad=new Course();
                ad.setT_id(r1.getString("id"));
                ad.setSt_id(r1.getString("st_id"));
                ad.setC_id(r1.getString("course_id"));
                ad.setAmount(r1.getString("amount"));
                ad.setDep_date(r1.getString("dep_date"));
                ad.setPayment_date(r1.getString("payment_method"));
                lst.add(ad);
            }
           
          
         }
         catch(Exception ex)
         {
             System.out.println("Exception"+ex);
         }
       return lst;   
    }
    
    
    public static ArrayList<Course> TransactionAll()
    {
        ArrayList <Course> lst=new ArrayList<Course>();
        
         try
         {
             
            MyLib obj=new MyLib();
            Connection cn=obj.create_connection();
            String sql="select * from transaction";
            PreparedStatement p1=cn.prepareStatement(sql);
            ResultSet r1=p1.executeQuery();
            int count=0;
            while(r1.next())
            {
                Course ad=new Course();
                String a=r1.getString("amount");
                ad.setAmount(a);
                ad.setSt_id(r1.getString("st_id"));
                ad.setDep_date(r1.getString("dep_date"));
                ad.setPayment_date(r1.getString("payment_method"));
                ad.setName(r1.getString("name"));
                ad.setC_name(r1.getString("c_name"));
                lst.add(ad);
            }
           
          
         }
         catch(Exception ex)
         {
             System.out.println("Exception"+ex);
         }
       return lst;   
    }
    
    public String insertdata()
    {
        String msg="";
        try{
            
            MyLib obj=new MyLib();
            Connection cn=obj.create_connection();
            String sql="insert into coursedata values(?,?,?,?,?)";
            PreparedStatement p1=cn.prepareStatement(sql);
            p1.setString(1, c_id);
            p1.setString(2, c_name);
            p1.setString(3, fee);
            p1.setString(4, join_date);
            p1.setString(5, st_id);
            
            int a=p1.executeUpdate();
            
            if(a==1)
            {
                msg="Registered successfully.";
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
    
    public static ArrayList<Course> Showdata()
    {
        ArrayList <Course> lst=new ArrayList<Course>();
        
         try
         {
             
            MyLib obj=new MyLib();
            Connection cn=obj.create_connection();
            String sql="select * from coursedata";
            PreparedStatement p1=cn.prepareStatement(sql);
            ResultSet r1=p1.executeQuery();
            int count=0;
            while(r1.next())
            {
               Course ad=new Course();
                ad.setC_id(r1.getString("c_id"));
                ad.setC_name(r1.getString("c_name"));
                ad.setFee(r1.getString("fee"));
                ad.setJoin_date(r1.getString("join_date"));
                ad.setSt_id(r1.getString("st_id"));
                lst.add(ad);
            }
           
          
         }
         catch(Exception ex)
         {
             System.out.println("Exception"+ex);
         }
       return lst;   
    }
    
    
    public static ArrayList<Course> CourseByEmail(String email)
    {
        ArrayList <Course> lst=new ArrayList<Course>();
        
         try
         {
             
            MyLib obj=new MyLib();
            Connection cn=obj.create_connection();
            String sql="select * from course where email='"+email+"'";
            PreparedStatement p1=cn.prepareStatement(sql);
            ResultSet r1=p1.executeQuery();
            int count=0;
            while(r1.next())
            {
               Course ad=new Course();
                ad.setC_name(r1.getString("c_name"));
                ad.setFee(r1.getString("fee"));
                ad.setJoin_date(r1.getString("join_date"));
                lst.add(ad);
            }
           
          
         }
         catch(Exception ex)
         {
             System.out.println("Exception"+ex);
         }
       return lst;   
    }
    
    public static Course fetchOne(String cid)
    {
        Course ad=null;
        try
        {
            MyLib obj=new MyLib();
            Connection cn=obj.create_connection();
            String sql="select * from coursedata where c_id='"+cid+"'";
            PreparedStatement p1=cn.prepareStatement(sql);
                
            ResultSet r1=p1.executeQuery();
            if(r1.next())
            {
               ad=new Course();
                ad.setC_id(r1.getString("c_id"));
                ad.setC_name(r1.getString("c_name"));
                ad.setFee(r1.getString("fee"));
                ad.setJoin_date(r1.getString("join_date"));
                ad.setSt_id(r1.getString("st_id"));
             }
        }
        
        catch(Exception e)
        {
            System.out.println("Error in fetching course details"+e.getMessage());
        }
        return ad;
        
    }
    
    public String DeleteCourse(String cid)
    {
        String msg="";
        try
        {
            MyLib obj=new MyLib();
            Connection cn=obj.create_connection();
            String sql="delete from coursedata where c_id='"+cid+"'";
            PreparedStatement p1=cn.prepareStatement(sql);
            int a=p1.executeUpdate();
            if(a==1)
            {
                msg="Course data deleted successfully";
            }
            else
            {
                 msg="Unable to delete Course data";
            }
            
        }
       
        catch(Exception e)
        {
            msg="Error in Delete data:"+e.getMessage();
        }
        return msg;
    }
    
    
    public String inserttransactiondata(String cid,String stid,String amt)
    {
        String msg="";
        try{
            
            MyLib obj=new MyLib();
            Connection cn=obj.create_connection();
            String sql="insert into transactiondata values(?,?,?,?,?,?)";
                PreparedStatement p1=cn.prepareStatement(sql);
                 p1.setString(1, "0");
                 p1.setString(2, stid);
                 p1.setString(3, cid);
                 p1.setString(4, amount);
                 p1.setLong(5,System.currentTimeMillis());
                 p1.setString(6,payment_date);
                int a=p1.executeUpdate();
                 if(a==1)
                 {
                     msg="Payment successfully.";
                 }
                 else
                 {
                     msg="Unable to Payment you. please contact to helpdesk";
                 } 
            
            
        }
        catch(Exception e)
        {
            System.out.println("Server issue try after sometime:"+e);
        }
        return msg;
    }
    
    
    
    
    public static ArrayList<Course> Due(String id)
    {
        ArrayList <Course> lst=new ArrayList<Course>();
        System.out.print("Call");
         try
         {
             
            MyLib obj=new MyLib();
            Connection cn=obj.create_connection();
            String sql="select * from due where st_id="+id;
            PreparedStatement p1=cn.prepareStatement(sql);
            ResultSet r1=p1.executeQuery();
            System.out.println("Sql"+sql);
            System.out.println("id:"+id);
            int count=0;
            while(r1.next())
            {
               Course ad=new Course();
                ad.setFee(r1.getString("fee"));
                ad.setAmount(r1.getString("amount"));
                lst.add(ad);
            }
         }
         catch(Exception ex)
         {
             System.out.println("Exception:"+ex);
         }
       return lst;   
    }
    
    
    
    public static ArrayList<Course> TransactionDataofStudent(String email)
    {
        ArrayList <Course> lst=new ArrayList<Course>();
        
         try
         {
             
            MyLib obj=new MyLib();
            Connection cn=obj.create_connection();
            String sql="select * from transaction where email='"+email+"'";
            PreparedStatement p1=cn.prepareStatement(sql);
            ResultSet r1=p1.executeQuery();
            int count=0;
            while(r1.next())
            {
               Course ad=new Course();
                ad.setAmount(r1.getString("amount"));
                ad.setDep_date(r1.getString("dep_date"));
                ad.setPayment_date(r1.getString("payment_method"));
                lst.add(ad);
            }
           
          
         }
         catch(Exception ex)
         {
             System.out.println("Exception"+ex);
         }
       return lst;   
    }
    
    public static ArrayList<Course> DueMy(String email)
    {
        ArrayList <Course> lst=new ArrayList<Course>();
        System.out.print("Email by Call:"+email);
         try
         {
             
            MyLib obj=new MyLib();
            Connection cn=obj.create_connection();
            String sql="select * from due where email='"+email+"'";
            PreparedStatement p1=cn.prepareStatement(sql);
            ResultSet r1=p1.executeQuery();
            System.out.println("Sql DBC:"+sql);
            int count=0;
            while(r1.next())
            {
               Course ad=new Course();
                ad.setFee(r1.getString("fee"));
                ad.setAmount(r1.getString("amount"));
                lst.add(ad);
            }
         }
         catch(Exception ex)
         {
             System.out.println("Exception:"+ex);
         }
       return lst;   
    }
    
    public static ArrayList<Course> DueAll()
    {
        ArrayList <Course> lst=new ArrayList<Course>();
        System.out.print("Call");
         try
         {
             
            MyLib obj=new MyLib();
            Connection cn=obj.create_connection();
            String sql="select * from due";
            PreparedStatement p1=cn.prepareStatement(sql);
            ResultSet r1=p1.executeQuery();
            System.out.println("Sql"+sql);
            
            int count=0;
            while(r1.next())
            {
               Course ad=new Course();
                ad.setFee(r1.getString("fee"));
                ad.setAmount(r1.getString("amount"));
                lst.add(ad);
            }
         }
         catch(Exception ex)
         {
             System.out.println("Exception:"+ex);
         }
       return lst;   
    }
}
