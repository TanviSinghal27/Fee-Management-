/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package models;

import java.sql.*;

/**
 *
 * @author V
 */
public class MyLib {
    
    public Connection create_connection()
    {
        Connection cn=null;
            try
            {
                
                Class.forName("com.mysql.jdbc.Driver");
                String path="jdbc:mysql://localhost:3306/fee";
                String dbUsers="root";
                String pass="";
                cn=DriverManager.getConnection(path,dbUsers,pass);
             
                
                
            }
            catch(Exception ex)
            {
                System.out.println("Unable to establish connection"+ex);
               
            }
            return cn;
    }
}
