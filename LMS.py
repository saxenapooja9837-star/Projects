library={}
users={}

admin_username = "admin"
admin_password = "1111"

print("========= ADMIN LOGIN =========")

username = input("Username: ")
password = input("Password: ")

if username == admin_username and password == admin_password:
    print("Login Successful")
else:
    print("Invalid Username or Password")
    exit()
    
while True:
    print("\n===============LIBRARY MANAGEMENT SYSTEM=================")
    print("1. Add Book")
    print("2. Update Book")
    print("3. Search Book")
    print("4. Delete Book")
    print("5. Issue Book")
    print("6. View All Book")
    print("7. Add User")
    print("8. Exit")

    choice=input("enter your choice:")

    if choice == "1":
        n=int(input("How many books do you want to add?"))
        for i in range(n):
            print(f"\nEnter details of Book{i+1}")
            book_id = input("Book ID:")
            if book_id in library:
                print("Book ID already exists.")
            else:
                name=input("Book Name:")
                author=input("Author Name:")
                publisher=input("Publisher:")
                category=input("Category:")
                edition=input("Edition:")
                price=float(input("Price:"))
                copies=int(input("Number of Copies:"))
                year=input("Publisher Year:")

                library[book_id]={
                    "Name":name,
                    "Author":author,
                    "Publisher":publisher,
                    "Category":category,
                    "Edition":edition,
                    "Price":price,
                    "Copies":copies,
                    "Year":year
                }
                print("Book Added Successfully.")
                       
    
    elif choice == "2":
        book_id = input("Enter Book ID: ")

        if book_id in library:
            book = library[book_id]

            print("\nPress Enter to keep old value.")

            name = input(f"Book Name [{book['Name']}]: ")
            if name != "":
                book["Name"] = name

            author = input(f"Author [{book['Author']}]: ")
            if author != "":
                book["Author"] = author

            publisher = input(f"Publisher [{book['Publisher']}]: ")
            if publisher != "":
                book["Publisher"] = publisher

            category = input(f"Category [{book['Category']}]: ")
            if category != "":
                book["Category"] = category

            edition = input(f"Edition [{book['Edition']}]: ")
            if edition != "":
                book["Edition"] = edition

            price = input(f"Price [{book['Price']}]: ")
            if price != "":
                book["Price"] = float(price)

            copies = input(f"Copies [{book['Copies']}]: ")
            if copies != "":
                book["Copies"] = int(copies)

            year = input(f"Year [{book['Year']}]: ")
            if year != "":
                book["Year"] = year

            print("Book Updated Successfully.")

        else:
                print("Book Not Found.")
         

   
    elif choice == "3":
        search = input("Enter Book ID or Book Name: ")

        found = False

        for book_id, book in library.items():
            if search == book_id or search.lower() == book["Name"].lower():

                print("\nBook Found")
                print("Book ID:", book_id)
                print("Book Name:", book["Name"])
                print("Author:", book["Author"])
                print("Publisher:", book["Publisher"])
                print("Category:", book["Category"])
                print("Edition:", book["Edition"])
                print("Price:", book["Price"])
                print("Copies:", book["Copies"])
                print("Year:", book["Year"])

                found = True
                break

            if not found:
                print("Book Not Found.")
            

    elif choice == "4":
            book_id=input("enter book id:")
            if book_id in library:
                print(library[book_id])
                ans=input("Delete book?(Yes/No):")

                if ans.lower() == "yes":
                    del library[book_id]
                    print("Book Delete Successfully")
                else:
                    print("Back to Main Menu")
            else:
                print("Book not found")


    elif choice == "5":
            issue_id=input("Issue Id:")
            book_id=input("Book Id:")

            if book_id in library:
                if library[book_id]["Copies"]>0:
                    user_id=input("Student/User Id:")
                    user_name=input("User Name:")
                    issue_date=input("Issue date:")
                    return_date=input("Return Date:")

                    library[book_id]["Copies"]-=1

                    print("\nBook Issued Successfully")
                    print("Issue Id:",issue_id)
                    print("Book:",library[book_id]["Name"])
                    print("User:",user_name)
                    print("Issue Date:",issue_date)
                    print("Return Date:",return_date)
                else:
                    print("Book Not Available:")
            else:
               print("Book Not Found")


    elif choice == "6":
        if len(library) == 0:
            print("No Books Available in Library.")
        else:
            print("\n================= ALL BOOKS =================")

        for book_id, data in library.items():
            print("\nBook ID:", book_id)

            for key, value in data.items():
                print(key, ":", value)

            if data["Copies"] > 0:
                print("Availability : Available")
            else:
                print("Availability : Not Available")
                print("------------------------------------------")


    elif choice == "7":
             user_id=input("User Id:")
             name=input("User Name:")
             password=input("password:")
             qualification=input("Qualification")
             address=input("Address:")
             salary=input("Salary:")

             users[user_id]={
                 "Name":name,
                 "Password":password,
                 "Qualification":qualification,
                 "Address":address,
                 "Salary":salary,
            }
             print("User Added Successfully:")


    elif choice == "8":
             ans=input("Do you want to exit?(yes/no):")
             if ans.lower() =="yes":
                 print("Thank you for using Library Management System.")
                 break
                
             else:
                continue
    else:
            print("Invalid Choice")
         



















            



            
    















             
            












    
    
            
                
            












            
            













            

