<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
pageEncoding="ISO-8859-1"%> <%@page import="java.sql.*" %>
<html lang="en">
  <header>
    <head>
      <meta charset="UTF-8" />
      <meta http-equiv="X-UA-Compatible" content="IE=edge" />
      <meta name="viewport" content="width=device-width, initial-scale=1.0" />
      <title>Flashpay</title>
      <% String username=session.getAttribute("username").toString(); Connection
      con; PreparedStatement pst; ResultSet rs; %>

      <link
        rel="stylesheet"
        href="https://maxst.icons8.com/vue-static/landings/line-awesome/font-awesome-line-awesome/css/all.min.css"
      />
      <link rel="stylesheet" href="Profile.css" />
    </head>
    <div class="container">
      <div class="navigation">
        <nav style="background: white">
          <label class="logo">FLASHPAY</label>
          <label class="line">MAKING PAYMENTS&nbsp;EASIER</label>
          <ul>
            <li><a href="About.html">About</a></li>
            <li><a href="home.html">Home</a></li>
            <li><a class="active" href="">Users</a></li>
            <li>
              <a href="Transaction.html">Transaction</a>
            </li>
            <li><a href="Contactus.html">Contact us</a></li>
            <li>
              <a
                href="logout.jsp"
                onclick="<%
					session.invalidate();//change
				%>"
                >Log Out</a
              >
              <i
                class="fa fa-user-circle"
                style="font-size: 36px; color: #000"
              ></i>
            </li>
          </ul>
        </nav>
      </div>
    </div>
    <body>
      <input type="checkbox" id="nav-toggle" />
      <div class="sidebar">
        <h1>
          <label for="nav-toggle">
            <span
              class="fas fa-bars"
              style="margin-left: 20px; margin-top: 15px"
            ></span>
          </label>
        </h1>
        <div class="sidebar-menu">
          <ul>
            <li>
              <a href=""><span>Profile</span></a>
            </li>
            <li>
              <a href=""><span>Card Details</span></a>
            </li>
            <li>
              <a href=""><span>Bank Details</span></a>
            </li>
            <li>
              <a href=""><span>Transaction History</span></a>
            </li>
            <li>
              <a href=""><span>Insurance</span></a>
            </li>
            <li>
              <a href=""><span>Investment</span></a>
            </li>
            <li>
              <a href=""><span>Loan</span></a>
            </li>
          </ul>
        </div>
      </div>
      <div class="bg-light">
        <div style="background: white">
          <div class="container">
            <div
              class="row d-flex justify-content-center"
              style="height: 700px"
            >
              <div class="col-md-10 mt-5 pt-5">
                <div class="row z-depth-3" style="width: 1025px">
                  <div
                    class="col-sm-4 bg-info rounded-left"
                    style="background: black !important"
                  >
                    <div class="card-block text-center text-white">
                      <i class="fas fa-user-tie fa-7x mt-5"></i>
                      <h2 class="font-weight-bold mt-4"><%=username %></h2>
                      <i class="far fa-edit fa-2x mb-4"></i>
                    </div>
                    <% try { Class.forName("com.mysql.cj.jdbc.Driver");
                    con=DriverManager.getConnection("jdbc:mysql://localhost:3306/Flashpay?user=root&password=Tanishq123");
                    pst=con.prepareStatement("select * from login where
                    username=? "); pst.setString(1,username);
                    rs=pst.executeQuery(); if(rs.next()) { String
                    obj=rs.getString("username"); HttpSession
                    ses=request.getSession(true); ses.setAttribute("username",
                    obj); %>
                  </div>
                  <div class="col-sm-8 bg-white rounded-right">
                    <h3 class="mt-3 text-center">Information</h3>
                    <hr class="badge-primary mt-0 w-100" />
                    <div class="row">
                      <div class="col-sm-7">
                        <p class="font-weight-bold" style="margin-bottom: 5rem">
                          Email:<%=rs.getString("emailid")%>
                        </p>
                        <h6 class="text-muted"></h6>

                        <p class="font-weight-bold">
                          Phone:<%=rs.getString("mobile")%>
                        </p>
                        <h6 class="text-muted"></h6>
                      </div>
                      <div>
                        <p class="font-weight-bold" style="margin-bottom: 5rem">
                          User Id:<%=rs.getString("userid")%>
                        </p>
                        <h6 class="text-muted"></h6>

                        <p class="font-weight-bold">
                          Bank:<%=rs.getString("bank")%>
                        </p>
                        <h6 class="text-muted"></h6>
                        <% } } catch(Exception e) {out.println(e);} %>
                      </div>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
      <!-- Font Awesome -->
      <link
        rel="stylesheet"
        href="https://use.fontawesome.com/releases/v5.8.2/css/all.css"
      />
      <!-- Google Fonts -->
      <link
        rel="stylesheet"
        href="https://fonts.googleapis.com/css?family=Roboto:300,400,500,700&display=swap"
      />
      <!-- Bootstrap core CSS -->
      <link
        href="https://cdnjs.cloudflare.com/ajax/libs/twitter-bootstrap/4.5.0/css/bootstrap.min.css"
        rel="stylesheet"
      />
      <!-- Material Design Bootstrap -->
      <link
        href="https://cdnjs.cloudflare.com/ajax/libs/mdbootstrap/4.19.1/css/mdb.min.css"
        rel="stylesheet"
      />
    </body>
  </header>
  <main>
    <div class="cards">
      <div class="card-single" style="background: url(Images/Card2.jpg)">
        <div>
          <h2 style="font-weight: bold">Card Details</h2>
          <p style="font-weight: bold">See your Card Details here...</p>
          <a href="#"
            ><input
              class="btn"
              type="button"
              value="Click Here"
              style="background: black; color: white; border-radius: 20px"
          /></a>
        </div>
      </div>
      <div
        class="card-single"
        style="
          background: url(Images/Bank2.jpg) no-repeat;
          background-size: cover;
        "
      >
        <div>
          <h2 style="font-weight: bold">Bank Details</h2>
          <p style="font-weight: bold">See your Bank Details here...</p>
          <a href="#"
            ><input
              class="btn"
              type="button"
              value="Click Here"
              style="background: black; color: white; border-radius: 20px"
          /></a>
        </div>
      </div>
      <div class="card-single" style="background: url(Images/Transaction.png)">
        <div>
          <h2 style="font-weight: bold">Transaction History</h2>
          <p style="font-weight: bold">See your Transaction History here...</p>
          <a href="Transaction.jsp"
            ><input
              class="btn"
              type="button"
              value="Click Here"
              style="background: black; color: white; border-radius: 20px"
          /></a>
        </div>
      </div>
      <div class="card-single" style="background: url(Images/Insurance.jpg)">
        <div>
          <h2 style="font-weight: bold">Insurance</h2>
          <p style="font-weight: bold">See your Insurence Details here...</p>
          <a href="#"
            ><input
              class="btn"
              type="button"
              value="Click Here"
              style="background: black; color: white; border-radius: 20px"
          /></a>
        </div>
      </div>
      <div
        class="card-single"
        style="
          background: url(Images/Investment.jpg) no-repeat;
          background-size: cover;
        "
      >
        <div>
          <h2 style="font-weight: bold">Investment</h2>
          <p style="font-weight: bold">See your Investment Details here...</p>
          <a href="#"
            ><input
              class="btn"
              type="button"
              value="Click Here"
              style="background: black; color: white; border-radius: 20px"
          /></a>
        </div>
      </div>
      <div class="card-single" style="background: url(Images/Loan.jpg)">
        <div>
          <h2 style="font-weight: bold">Loan</h2>
          <p style="font-weight: bold">See your Loan Details here...</p>
          <a href="#"
            ><input
              class="btn"
              type="button"
              value="Click Here"
              style="background: black; color: white; border-radius: 20px"
          /></a>
        </div>
      </div>
    </div>
  </main>
</html>
