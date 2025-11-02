<%@include file="C1.jsp"%>
<html>
    <h1>Change Password</h1>
    <form method="post" action="ChangePassword1.jsp" onsubmit="return A()">
        <p>Current Password<input type="text" id="t1" name="pass" placeholder="Enter your current password here"/></p>
        <p>New Password<input type="text" id="t2" name="newpassword" placeholder="Enter your new password here"/></p>
        <p>Confirm Password<input type="text" id="t3" name="cpass" placeholder="Enter your confirm password here"/></p>
        <p><button type="submit" id="btn1">Change Password</button></p>
    </form>
    <script>
        function A() 
        {
            var t1,t2,t3,t4,t5,t6,er1,er2,er3,er4,er5,er6;
            t1=document.getElementById("t1");
            t2=document.getElementById("t2");
            
            var v1,v2,v3,v4,v5,v6;
            v1=t1.value;
            v2=t2.value;
            
            //clear old message
            er1.innerHTML="";
            er2.innerHTML="";
            
            if(v1==null || v1=="")
            {
                //alert("name")
                er1.innerHTML=" plz enter password";
                t1.focus();
                return false;
            }
            else if(check_password(v1,v2)==false)
            {
                er2.innerHTML="password does not match";
                t2.select();
                return false;
            }
            
            
            
           
           
            
        }

        function check_password(q,r) 
        {
            if(q!=r)                   //function for matching password
            {
                return false;
            }
            else
            {
                return true;
            }
            
        }

    </script>

</html>
<%@include file="C2.jsp"%>
