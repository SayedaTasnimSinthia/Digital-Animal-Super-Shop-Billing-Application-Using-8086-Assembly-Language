

; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt
org 100h   
jmp start 




;---------------------------------------------------------------------------------------------  
;---------------------------------------------------------------------------------------------
;------------------------------------------VARIABLES------------------------------------------ 
;--------------------------------------------------------------------------------------------- 
;---------------------------------------------------------------------------------------------  


selectedItemPrice db 0

productQuantity db 0

subtotalItem db 0

subtotalAmount db 0

discount db 0

reward db 0

finalTotal db 0  
 

   
   
   

;--------------------------------------------------------------------------------------------   
;--------------------------------------------------------------------------------------------
;----------------------------------------DATA SECTION---------------------------------------- 
;-------------------------------------------------------------------------------------------- 
;--------------------------------------------------------------------------------------------   


  
welcome db "=======================================================================",10,13 
        db "------------------ SINTHIA'S SMART ANIMAL SUPER SHOP ------------------",10,13 
        db "=======================================================================",10,13,"$"
          
                 
                               
                               
                               
;-------------------------------------------------------------------------------------------- main menu
mainMenu db 10,13,10,13,10,13,"------------------------------ MAIN MENU ------------------------------",10,13
         db "-----------------------------------------------------------------------",10,13    
         db "1. Go to Product Catalog",10,13
         db "2. View Shopping Cart Summary",10,13
         db "3. Proceed to Billing Counter",10,13
         db "4. Read About SINTHIA'S SMART ANIMAL SUPER SHOP",10,13
         db "5. View Contact Information",10,13
         db "6. Exit",10,13,10,13
                                     
                                     
         db "Choose a category: $"       
         
         
                             
                             
                             
;-------------------------------------------------------------------------------------------- product types and description
productCategory db 10,13,10,13,10,13,"-------------------------- PRODUCTS CATEGORY --------------------------",10,13
                db "-----------------------------------------------------------------------",10,13  

                db "1. Live Animals",10,13
                db "2. Dairy Products",10,13
                db "3. Seafood",10,13
                db "4. Pet Food",10,13
                db "5. Back To Main Menu",10,13,10,13
                                            
                                            
                db "Choose a category: $"       
         
         
                             
                             
                             
;-------------------------------------------------------------------------------------------- live animals
liveAnimals db 10,13,10,13,10,13,"----------------------------- LIVE ANIMAL -----------------------------",10,13
            db "-----------------------------------------------------------------------",10,13  


            db "1. Kitten",10,13
            db "Price: 3 dollar",10,13,10,13 
            
            db "2. Cow",10,13 
            db "Price: 5 dollar",10,13,10,13
            
            db "3. Goat",10,13   
            db "Price: 4 dollar",10,13,10,13  
            
            db "4. Back To Product Category",10,13,10,13 
            
            db "5. Back To Main Menu",10,13,10,13
                               
                                   
         
            db "Choose a category: $"       
         
                       
                       
                       
         
;--------------------------------------------------------------------------------------------
kitten db 10,13,10,13,10,13,"------------------------------- KITTEN --------------------------------",10,13
       db "-----------------------------------------------------------------------",10,13  

       db "Animal ID    : KITTEN-2026-0087",10,13
       db "Color        : Gray With White Paws",10,13 
       db "Breed        : British Shorthair",10,13  
       db "Age          : 2 months",10,13
       db "Species      : Cat",10,13   
       db "Gender       : Male",10,13  
       db "Weight       : 1.5 kg",10,13 
       db "Price        : 3 dollar",10,13  
       db "Available    : 10",10,13,10,13
     
     
     
       db "1. Add to cart",10,13 
       
       db "2. Back To Live Animals",10,13
       
       db "3. Back To Product Category",10,13 
            
       db "4. Back To Main Menu",10,13,10,13       
                                    
                                                 
                                                 
       db "Choose a category: $"        
     
                 
                 
                 

;--------------------------------------------------------------------------------------------
cow db 10,13,10,13,10,13,"--------------------------------- COW ---------------------------------",10,13
    db "-----------------------------------------------------------------------",10,13  

    db "Animal ID    : COW-2026-0145",10,13
    db "Color        : Black and White",10,13 
    db "Breed        : Holstein Friesian Cross",10,13  
    db "Age          : 3 years 8 months",10,13
    db "Species      : Cattle",10,13   
    db "Gender       : Female",10,13  
    db "Weight       : 430 kg",10,13 
    db "Height       : 145 cm",10,13  
    db "Price        : 5 dollar",10,13  
    db "Available    : 53",10,13,10,13 
     
     
     
    db "1. Add to cart",10,13 
       
    db "2. Back To Live Animals",10,13
       
    db "3. Back To Product Category",10,13 
            
    db "4. Back To Main Menu",10,13,10,13    
    
    
    db "Choose a category: $"      
     
     
              
              
              
;--------------------------------------------------------------------------------------------
goat db 10,13,10,13,10,13,"-------------------------------- GOAT ---------------------------------",10,13
     db "-----------------------------------------------------------------------",10,13  

     db "Animal ID    : GOAT-2026-0214",10,13
     db "Color        : Black With White Markings",10,13 
     db "Breed        : Black Bengal",10,13  
     db "Age          : 1 years",10,13
     db "Species      : Goat",10,13   
     db "Gender       : Female",10,13  
     db "Weight       : 32 kg",10,13 
     db "Height       : 68 cm",10,13  
     db "Price        : 4 dollar",10,13  
     db "Available    : 72",10,13,10,13 
     
     
     
     db "1. Add to cart",10,13 
       
     db "2. Back To Live Animals",10,13
       
     db "3. Back To Product Category",10,13 
            
     db "4. Back To Main Menu",10,13,10,13             
     
     
     db "Choose a category: $"                                            
                          
           
           
           
        
;-------------------------------------------------------------------------------------------- dairy products
dairyProducts db 10,13,10,13,10,13,"---------------------------- DAIRY PRODUCT ----------------------------",10,13
              db "-----------------------------------------------------------------------",10,13  

           
              db "1. Cow Milk",10,13
              db "Price: 2 dollar",10,13,10,13 
            
              db "2. Cheese",10,13 
              db "Price: 3 dollar",10,13,10,13
             
            
              db "3. Back To Product Category",10,13,10,13  
            
              db "4. Back To Main Menu",10,13,10,13
                                          
                                          
              db "Choose a category: $"       
               
               
                    
                    
                    
;-------------------------------------------------------------------------------------------- 
milk db 10,13,10,13,10,13,"-------------------------------- MILK ---------------------------------",10,13
     db "-----------------------------------------------------------------------",10,13  


     db "Product ID   : MILK-2026-0108",10,13
     db "Source       : Cattle",10,13 
     db "Net Volume   : 1 liter",10,13
     db "Expiry Date  : 15 June 2026",10,13
     db "Price        : 2 dollar per liter",10,13  
     db "Available    : 72 liter",10,13,10,13 
     
     
     
     db "1. Add to cart", 10,13 
       
     db "2. Back To Dairy Products",10,13
       
     db "3. Back To Product Category",10,13 
            
     db "4. Back To Main Menu",10,13,10,13         
     
     
     db "Choose a category: $" 
     
     
     
     
     
;-------------------------------------------------------------------------------------------- 
cheese db 10,13,10,13,10,13,"------------------------------- CHEESE --------------------------------",10,13
       db "-----------------------------------------------------------------------",10,13  

       db "Product ID   : CHEESE-2026-0235",10,13
       db "Source       : Cow Milk",10,13 
       db "Net Volume   : 1 kg",10,13
       db "Expiry Date  : 15 July 2026",10,13
       db "Price        : 3 dollar per kg",10,13  
       db "Available    : 22 kg",10,13,10,13 
     
     
     
       db "1. Add to cart",10,13 
       
       db "2. Back To Dairy Products",10,13
       
       db "3. Back To Product Category",10,13 
            
       db "4. Back To Main Menu",10,13,10,13           
     
     
       db "Choose a category: $"  
       
       
       
       
       
;-------------------------------------------------------------------------------------------- seafood
seaFood db 10,13,10,13,10,13,"------------------------------ SEA FOOD -------------------------------",10,13
        db "-----------------------------------------------------------------------",10,13  

  
        db "1. Shrimp",10,13
        db "Price: 2 dollar",10,13,10,13 
            
        db "2. Crab",10,13 
        db "Price: 3 dollar",10,13,10,13  
              
        db "3. Octopus",10,13 
        db "Price: 5 dollar",10,13,10,13
             
            
        db "4. Back To Product Category",10,13,10,13  
            
        db "5. Back To Main Menu",10,13,10,13
                                          
                                          
        db "Choose a category: $"       
         
                       
                       
                       
         
;--------------------------------------------------------------------------------------------
shrimp db 10,13,10,13,10,13,"------------------------------- SHRIMP --------------------------------",10,13
       db "-----------------------------------------------------------------------",10,13  

       db "Product ID   : SHRIMP-2026-0182",10,13
       db "Source       : Farm Raised",10,13 
       db "Size         : Large",10,13  
       db "Color        : Natural Gray",10,13
       db "Expiry Date  : 29 May 2026",10,13 
       db "Weight       : 1 kg",10,13 
       db "Price        : 2 dollar per kg",10,13 
       db "Available    : 71 kg ",10,13,10,13 
                 
                 
       db "1. Add to cart",10,13 
       
       db "2. Back To Seafood",10,13
       
       db "3. Back To Product Category",10,13 
            
       db "4. Back To Main Menu",10,13,10,13             
                                    
                                    
       db "Choose a category: $"  
 
                       
                       
                       
         
;--------------------------------------------------------------------------------------------
crab db 10,13,10,13,10,13,"-------------------------------- CRAB ---------------------------------",10,13
     db "-----------------------------------------------------------------------",10,13  

     db "Product ID   : CRAB-2026-0304",10,13
     db "Source       : Farm Raised",10,13 
     db "Size         : Large",10,13  
     db "Color        : Natural Brown",10,13
     db "Expiry Date  : 1 August 2026",10,13 
     db "Weight       : 1 kg",10,13 
     db "Price        : 3 dollar per kg",10,13 
     db "Available    : 12 kg",10,13,10,13 
     
     
     db "1. Add to cart",10,13 
       
     db "2. Back To Seafood",10,13
       
     db "3. Back To Product Category",10,13 
            
     db "4. Back To Main Menu",10,13,10,13             
                                    
                                    
     db "Choose a category: $"   
 
                       
                       
                       
         
;--------------------------------------------------------------------------------------------
octopus db 10,13,10,13,10,13,"------------------------------- OCTOPUS -------------------------------",10,13
        db "-----------------------------------------------------------------------",10,13  


        db "Product ID   : OCTOPUS-2026-0412",10,13
        db "Source       : Farm Raised",10,13 
        db "Size         : Medium",10,13  
        db "Color        : Natural Gray and Pink",10,13
        db "Expiry Date  : 15 August 2026",10,13 
        db "Weight       : 1 kg",10,13 
        db "Price        : 5 dollar per kg",10,13  
        db "Available    : 21 kg",10,13,10,13 
    
     
        db "1. Add to cart",10,13 
       
        db "2. Back To Seafood",10,13
       
        db "3. Back To Product Category",10,13 
             
        db "4. Back To Main Menu",10,13,10,13            
                                    
                                    
        db "Choose a category: $"    
                                                             
       
       
       
       
       
;------------- ------------------------------------------------------------------------------- pet food
petFood db 10,13,10,13,10,13,"------------------------------ PET FOOD -------------------------------",10,13
        db "-----------------------------------------------------------------------",10,13  


        db "1. Premium Cat Food",10,13
        db "Price: 3 dollar",10,13,10,13 
            
        db "2. High Protein Dog Food",10,13 
        db "Price: 2 dollar",10,13,10,13  
              
       
        db "3. Back To Product Category",10,13,10,13    
        
            
        db "4. Back To Main Menu",10,13,10,13
                                          
                                          
        db "Choose a category: $"
  
     
     
     
     
     
;-------------------------------------------------------------------------------------------- 
catFood db 10,13,10,13,10,13,"------------------------------ CAT FOOD -------------------------------",10,13
        db "-----------------------------------------------------------------------",10,13  

        db "Product ID   : CatFood-2026-0235",10,13
        db "For Pet      : Cat",10,13 
        db "Food Type    : Dry Food",10,13   
        db "Flavor       : Chicken & Salmon",10,13    
        db "Age Group    : Kitten & Adult",10,13    
        db "Net Volume   : 1 kg",10,13
        db "Expiry Date  : 15 July 2027",10,13
        db "Price        : 3 dollar per kg",10,13  
        db "Available    : 15 kg",10,13,10,13 
     
     
     
        db "1. Add to cart",10,13 
       
        db "2. Back To Pet Food",10,13
       
        db "3. Back To Product Category",10,13 
            
        db "4. Back To Main Menu",10,13,10,13             
     
     
        db "Choose a category: $"
     
     
     
     
     
;-------------------------------------------------------------------------------------------- 
dogFood db 10,13,10,13,10,13,"------------------------------ DOG FOOD -------------------------------",10,13
        db "-----------------------------------------------------------------------",10,13  

        db "Product ID   : DogFood-2026-4144",10,13
        db "For Pet      : Dog",10,13 
        db "Food Type    : Dry Food",10,13   
        db "Flavor       : Beef & Vegetable",10,13    
        db "Age Group    : Adult",10,13    
        db "Net Volume   : 1 kg",10,13
        db "Expiry Date  : 7 July 2027",10,13
        db "Price        : 2 dollar per kg",10,13  
        db "Available    : 14 kg",10,13,10,13 
     
     
     
        db "1. Add to cart",10,13 
       
        db "2. Back To Pet Food",10,13
       
        db "3. Back To Product Category",10,13 
            
        db "4. Back To Main Menu",10,13,10,13            
       
     
     
        db "Choose a category: $"  
        
        
        
        
        
;-------------------------------------------------------------------------------------------- quantity of products
quantity db 10,13,10,13,"Enter quantity (1-9): $"      
        
        
        
        
        
;-------------------------------------------------------------------------------------------- confirming what user want to do after choosing qunatity
choiceAfterQuantitySelection db 10,13,10,13,"Item Added Successfully!",10,13,10,13 

                             db "What would you like to do?",10,13
                             db "1. Continue Shopping",10,13 
                             db "2. View Cart",10,13 
                             db "3. View Billing Counter",10,13 
                             db "4. Go to Home",10,13,10,13  
                             
                             db "Choose a category: $"      
        
        
        
        
        
;-------------------------------------------------------------------------------------------- cart  
cart db 10,13,10,13,10,13,"-------------------------------- CART ---------------------------------",10,13
     db "-----------------------------------------------------------------------",10,13,"$"  

  
 

totalItem db 10,13,"Total Item: $"       
                                         
                                         
cartTotalAmount db 10,13,"Total Amount: $"    


choiceAfterViewingCart db 10,13,10,13,"What would you like to do?",10,13
                       db "1. Continue Shopping",10,13 
                       db "2. View Billing Counter",10,13 
                       db "3. Go to Home",10,13,10,13 
                         
                       db "Choose a category: $"        
        
        
        
        
        
;-------------------------------------------------------------------------------------------- final bill  
emptyCart db 10,13,10,13,10,13,"Your cart is empty! Please add items first. $"  


finalBillWithoutDiscountAndReward db 10,13,10,13,10,13,"-------------------------------- BILL ---------------------------------",10,13
                                  db "-----------------------------------------------------------------------",10,13,"$"


finalBill db 10,13,10,13,10,13,"----------------------------- FINAL BILL ------------------------------",10,13
          db "-----------------------------------------------------------------------",10,13,"$"

   
                                                 
billTotalAmount db "Total Amount: $"   


discountAmount db "Total Discount: $"  


rewardAmount db "Total Reward Amount: $"


FinalAmount db "Total Amount: $"


confirmOrder db 10,13,10,13,"Confirm Order?", 10,13 
             db "1. Yes", 10,13    
             db "2. No (Go to Home Menu)",10,13,10,13    
             
             
             db "Choose a category: $"  
             
                     

thankingAfterConfirmingOrder db 10,13,10,13,"Thank you for shopping! $"     
                                   
                                   
         
              
        
      
;-------------------------------------------------------------------------------------------- reward game 
playGame db 10,13,10,13,10,13,"Do you want to play a game?",10,13  

             db "1. Yes", 10,13    
             db "2. No",10,13,10,13
             db "Choose a category: $"         
             


typeOfGame db 10,13,10,13,10,13,"What do you want to play?", 10,13 

           db "1. Animal Trivia", 10,13    
           db "2. The Mystery Egg",10,13,10,13
           db "Choose a category: $"         
          
                              


animalTrivia db 10,13,10,13,"Q: I have an outstanding memory, 3 hearts and",10,13 
             db "my blood runs completely blue. What am I?",10,13 
             db "1. Blue Whale",10,13 
             db "2. Great White Shark",10,13 
             db "3. Octopus",10,13,10,13 
             db "Your Answer : $" 
                                  
                                  
                                  
                                       
triviaWin db 10,13,10,13,"CORRECT! 1 Dollar Deducted from your bill!! $" 
                                    
          
                                    
                                    
                                    
triviaLoss db 10,13,10,13,"INCORRECT! Better Luck Next Time! $"  
       
                                                
                                 
                                 
                                 
mysteryEgg db 10,13,10,13,"Pick a Mystery Egg to Crack!",10,13
           db "Choose Egg 1, 2, or 3: $"  
                                     
                                     
                                     
                                    
eggLoss db 10,13,10,13,"INCORRECT EGG! Better Luck Next Time! $"  
           
           
           
                                                                                     
eggWin db 10,13,10,13,"LUCKY YOU! A golden chick hatched! You win a 1 dollar discount from your bill $" 








      
;-------------------------------------------------------------------------------------------- about
about db 10,13,10,13,10,13,"--------------- ABOUT SINTHIA'S SMART ANIMAL SUPER SHOP ---------------",10,13
      db "-----------------------------------------------------------------------",10,13  

          

      db "Welcome to SINTHIA'S SMART ANIMAL SUPER SHOP!",10,13
      db "We are a modern animal and animal based product marketplace.",10,13
      db "We focused on providing healthy, safe and premium quality products for customers",10,13
                            
                            
      db "Our Categories:",10,13
      db "Live Animals, Dairy Products, Seafood, Premium Pet Food",10,13
                         
                         
      db "Our Mission:",10,13
      db "To create a smart shopping experience through",10,13
      db "quality products, fair pricing and customer care.",10,13
                           
                         
      db "Shop Hours:",10,13 
      db "Saturday - Thursday : 9 AM - 7 PM",10,13
       
      db "Press 1 to go back: $"
        

          
          
          
          
;-------------------------------------------------------------------------------------------- contact info
contactInfo db 10,13,10,13,10,13,"------------------------- CONTACT INFORMATION -------------------------",10,13
            db "-----------------------------------------------------------------------",10,13  

  
            
            db "Store Name:",10,13
            db "SINTHIA'S SMART ANIMAL SUPER SHOP",10,13

            db "Address:"
            db "1845 West Oak Street",10,13    
            db "Dallas, TX 75201",10,13
            db "USA",10,13,10,13

            db "Phone:",10,13
            db "+1 (214) 555-0187",10,13

            db "Email:",10,13
            db "sinthiasmartshop@gmail.com",10,13

            db "Customer Service:",10,13
            db "Available: 10 AM - 5 PM",10,13


            db "Website:",10,13
            db "www.sinthiasmartshop.com",10,13,10,13
            
            
            db "Press 1 to go back: $"  
            
            




;--------------------------------------------------------------------------------------------   
;--------------------------------------------------------------------------------------------
;----------------------------------------CODE SECTION---------------------------------------- 
;-------------------------------------------------------------------------------------------- 
;--------------------------------------------------------------------------------------------  


start:

mov al, 0
mov subtotalItem, al
mov subtotalAmount, al
mov discount, al
mov reward, al
mov finalTotal, al
mov selectedItemPrice, al
mov productQuantity, al
                                                  
                                                  
                                                  
                                                  
;-------------------------------------------------------------------------------------------- welcome
mov ah, 09h
lea dx, welcome
int 21h  

jmp mainMenuCode


;-------------------------------------------------------------------------------------------- show main memnu 
mainMenuCode:
mov ah, 09h
lea dx, mainMenu
int 21h   

mov ah, 01h
int 21h  

cmp al, '1'
je productCategoryCode

cmp al, '2'
je cartCode
       
cmp al, '3'
je finalBillWithoutDiscountAndRewardCode

cmp al, '4'
je aboutCode      
  
cmp al, '5'
je contactInfoCode 

cmp al, '6'
je exitCode

jmp mainMenuCode 




;-------------------------------------------------------------------------------------------- input choice after choosing about info viewing
aboutCode:      

mov ah, 09h
lea dx, about
int 21h   



mov ah, 01h
int 21h  


cmp al, '1'
je mainMenuCode


jmp mainMenuCode 






;-------------------------------------------------------------------------------------------- input choice after choosing contact info viewing
contactInfoCode:  

mov ah, 09h
lea dx, contactInfo
int 21h   



mov ah, 01h
int 21h 


cmp al, '1'
je mainMenuCode


jmp mainMenuCode 




                   
;-------------------------------------------------------------------------------------------- input choice after choosing product category
productCategoryCode: 

mov ah, 09h
lea dx, productCategory
int 21h   



mov ah, 01h
int 21h 
 


cmp al, '1'
je liveAnimalsCode 


cmp al, '2'
je dairyProductsCode
    
    
cmp al, '3'
je seaFoodCode


cmp al, '4'
je petFoodCode


cmp al, '5'
je mainMenuCode


jmp productCategoryCode 

            
       
          
          
                   
;-------------------------------------------------------------------------------------------- input choice after choosing live animals
liveAnimalsCode: 

mov ah, 09h
lea dx, liveAnimals
int 21h   



mov ah, 01h
int 21h 



cmp al, '1'
je kittenCode 


cmp al, '2'
je cowCode
    
    
cmp al, '3'
je goatCode


cmp al, '4'
je productCategoryCode


cmp al, '5'
je mainMenuCode


jmp liveAnimalsCode 

            
     
                       

            
                   
;-------------------------------------------------------------------------------------------- input choice after choosing dairy products
dairyProductsCode:
mov ah, 09h
lea dx, dairyProducts
int 21h   



mov ah, 01h
int 21h 


cmp al, '1'
je milkCode 


cmp al, '2'
je cheeseCode
    

cmp al, '3'
je productCategoryCode


cmp al, '4'
je mainMenuCode


jmp dairyProductsCode 

            
       
          
          
                   
;-------------------------------------------------------------------------------------------- input choice after choosing sea food
seaFoodCode:

  
mov ah, 09h
lea dx, seaFood
int 21h   



mov ah, 01h
int 21h  



cmp al, '1'
je shrimpCode 


cmp al, '2'
je crabCode
    
    
cmp al, '3'
je octopusCode


cmp al, '4'
je productCategoryCode


cmp al, '5'
je mainMenuCode


jmp seaFoodCode

            
     
                       

            
                   
;-------------------------------------------------------------------------------------------- input choice after choosing pet food
petFoodCode:

mov ah, 09h
lea dx, petFood
int 21h   



mov ah, 01h
int 21h   


cmp al, '1'
je catFoodCode


cmp al, '2'
je dogFoodCode
    

cmp al, '3'
je productCategoryCode


cmp al, '4'
je mainMenuCode


jmp petFoodCode   





;-------------------------------------------------------------------------------------------- input choice after choosing kitten
kittenCode:

mov ah, 09h
lea dx, kitten
int 21h   



mov ah, 01h
int 21h     


cmp al, '1'  

je skipkitten


cmp al, '2'
je liveAnimalsCode
    

cmp al, '3'
je productCategoryCode


cmp al, '4'
je mainMenuCode


jmp kittenCode  


skipkitten:
mov al, 3
mov selectedItemPrice, al
jmp quantityCode


;-------------------------------------------------------------------------------------------- input choice after choosing cow
cowCode:

mov ah, 09h
lea dx, cow
int 21h   



mov ah, 01h
int 21h    


cmp al, '1'
je skipcow


cmp al, '2'
je liveAnimalsCode
    

cmp al, '3'
je productCategoryCode


cmp al, '4'
je mainMenuCode


jmp cowCode 


skipcow:  
mov al, 5
mov selectedItemPrice,al
jmp quantityCode



;-------------------------------------------------------------------------------------------- input choice after choosing goat
goatCode:

mov ah, 09h
lea dx, goat
int 21h   



mov ah, 01h
int 21h   


cmp al, '1'
je skipgoat


cmp al, '2'
je liveAnimalsCode
    

cmp al, '3'
je productCategoryCode


cmp al, '4'
je mainMenuCode


jmp goatCode 
       

skipgoat:  
mov al, 4
mov selectedItemPrice,al
jmp quantityCode



;-------------------------------------------------------------------------------------------- input choice after choosing milk 
milkCode:

mov ah, 09h
lea dx, milk
int 21h   



mov ah, 01h
int 21h   


cmp al, '1'
je skipmilk


cmp al, '2'
je dairyProductsCode
    

cmp al, '3'
je productCategoryCode


cmp al, '4'
je mainMenuCode


jmp milkCode  
       

skipmilk: 
mov al, 2
mov selectedItemPrice,al
jmp quantityCode


;-------------------------------------------------------------------------------------------- input choice after choosing cheese
cheeseCode:

mov ah, 09h
lea dx, cheese
int 21h   



mov ah, 01h
int 21h     


cmp al, '1'
je skipcheese


cmp al, '2'
je dairyProductsCode
    

cmp al, '3'
je productCategoryCode


cmp al, '4'
je mainMenuCode


jmp cheeseCode     
       

skipcheese:   
mov al, 3
mov selectedItemPrice,al
jmp quantityCode




;-------------------------------------------------------------------------------------------- input choice after choosing shrimp
shrimpCode:

mov ah, 09h
lea dx, shrimp
int 21h   



mov ah, 01h
int 21h     


cmp al, '1'
je skipshrimp


cmp al, '2'
je seaFoodCode
    

cmp al, '3'
je productCategoryCode


cmp al, '4'
je mainMenuCode


jmp shrimpCode         
       

skipshrimp:  
mov al, 2
mov selectedItemPrice,al
jmp quantityCode



;-------------------------------------------------------------------------------------------- input choice after choosing crab
crabCode:
mov ah, 09h
lea dx, crab
int 21h   



mov ah, 01h
int 21h  


cmp al, '1'
je skipcrab


cmp al, '2'
je seaFoodCode
    

cmp al, '3'
je productCategoryCode


cmp al, '4'
je mainMenuCode


jmp crabCode     
       

skipcrab:   
mov al, 3
mov selectedItemPrice, al
jmp quantityCode




;-------------------------------------------------------------------------------------------- input choice after choosing octopus
octopusCode:

mov ah, 09h
lea dx, octopus
int 21h   



mov ah, 01h
int 21h  


cmp al, '1'
je skipoctopus


cmp al, '2'
je seaFoodCode
    

cmp al, '3'
je productCategoryCode


cmp al, '4'
je mainMenuCode


jmp octopusCode       
       

skipoctopus: 
mov al, 5
mov selectedItemPrice,al
jmp quantityCode




;-------------------------------------------------------------------------------------------- input choice after choosing cat food
catFoodCode:

mov ah, 09h
lea dx, catFood
int 21h   



mov ah, 01h
int 21h  

cmp al, '1'
je skipcatfood


cmp al, '2'
je petFoodCode
    

cmp al, '3'
je productCategoryCode


cmp al, '4'
je mainMenuCode


jmp catFoodCode 
          
       
skipcatfood: 
mov al, 3
mov selectedItemPrice,al
jmp quantityCode





;-------------------------------------------------------------------------------------------- input choice after choosing dog food
dogFoodCode:

mov ah, 09h
lea dx, dogFood
int 21h   



mov ah, 01h
int 21h   


cmp al, '1'
je skipdogfood


cmp al, '2'
je petFoodCode
    

cmp al, '3'
je productCategoryCode


cmp al, '4'
je mainMenuCode


jmp dogFoodCode 
          
       
skipdogfood:  
mov al, 2
mov selectedItemPrice,al
jmp quantityCode



;-------------------------------------------------------------------------------------------- quantity no
 
quantityCode:

mov ah,09h
lea dx, quantity
int 21h

mov ah,01h
int 21h

   
cmp al, '1'
jb  quantityCode
cmp al, '9'
ja  quantityCode



sub al, '0'
mov productQuantity, al



mov al, productQuantity
mov bl, subtotalItem
add bl, al
mov subtotalItem, bl       



mov al, productQuantity
xor ah, ah                  
mov bl, selectedItemPrice
mul bl                      




mov bl, subtotalAmount
add bl, al
mov subtotalAmount, bl      



jmp choiceAfterQuantitySelectionCode

   

;-------------------------------------------------------------------------------------------- input choice after choosing quantity no
choiceAfterQuantitySelectionCode:

mov ah, 09h
lea dx, choiceAfterQuantitySelection
int 21h   



mov ah, 01h
int 21h    



cmp al, '1'
je productCategoryCode


cmp al, '2'
je cartCode
    

cmp al, '3'
je finalBillWithoutDiscountAndRewardCode


cmp al, '4'
je mainMenuCode


jmp choiceAfterQuantitySelectionCode  
       




;-------------------------------------------------------------------------------------------- cart 
cartCode: 
                    
mov ah, 09h
lea dx, cart
int 21h                      
        
        
mov ah, 09h
lea dx, totalItem
int 21h             
             
mov al, subtotalItem
call printnum

                   
                    
mov ah, 09h
lea dx, cartTotalAmount
int 21h             
             
                    
mov al, subtotalAmount
call printnum    
                    
                    
                    
jmp choiceAfterViewingCartCode     






;-------------------------------------------------------------------------------------------- choice after viewing cart


choiceAfterViewingCartCode: 


mov ah, 09h
lea dx, choiceAfterViewingCart
int 21h   



mov ah, 01h
int 21h   



cmp al, '1'
je productCategoryCode
    
    
cmp al, '2'
je finalBillWithoutDiscountAndRewardCode


cmp al, '3'
je mainMenuCode      
  



jmp choiceAfterViewingCartCode 
                           
                    

  
   

;-------------------------------------------------------------------------------------------- final bill code without discount and reward

finalBillWithoutDiscountAndRewardCode: 


cmp subtotalItem, 0
je emptyCartCode 


mov ah, 09h
lea dx, finalBillWithoutDiscountAndReward
int 21h   



mov ah, 09h
lea dx, totalItem
int 21h             
             
mov al, subtotalItem
call printnum
                  

mov ah, 09h
lea dx, billTotalAmount
int 21h             
             
                    
mov al, subtotalAmount
call printnum   


mov ah, 09h
lea dx, confirmOrder
int 21h 



mov ah, 01h
int 21h
                  
                    

cmp al, '1'
je playGameCode
    
    
cmp al, '2' 
je mainMenuCode



jmp finalBillWithoutDiscountAndRewardCode
 






;-------------------------------------------------------------------------------------------- final bill code with discount


finalBillCode: 
                 
cmp subtotalItem, 0
je emptyCartCode 

call discountCode  





mov ah, 09h
lea dx, finalBill
int 21h   



mov ah, 09h
lea dx, totalItem
int 21h 
            
             
mov al, subtotalItem
call printnum

                      

mov ah, 09h
lea dx, discountAmount
int 21h 


mov al, discount
call printnum 



                    
    

mov ah, 09h
lea dx, billTotalAmount
int 21h             
             
                    
mov al, subtotalAmount
sub al, discount
mov finalTotal, al
call printnum    
              

                  
                    


jmp thankYouCode 

 
 
 


                                   




                  
;-------------------------------------------------------------------------------------------- ending bill after playing

finalBillCodeWithReward:   

cmp subtotalItem, 0
je emptyCartCode              
                  
call discountCode  
 

                      
mov ah, 09h
lea dx, finalBill
int 21h   



mov ah, 09h
lea dx, totalItem
int 21h             
             
mov al, subtotalItem
call printnum




mov ah, 09h
lea dx, discountAmount
int 21h 


mov al, discount
call printnum
                               



mov ah, 09h
lea dx, rewardAmount
int 21h   


mov al, reward
call printnum


 

mov ah, 09h
lea dx, billTotalAmount
int 21h             
              
              
              
                    
mov al, subtotalAmount
sub al, discount
sub al, reward
mov finalTotal, al
call printnum   



jmp thankYouCode 


  




;-------------------------------------------------------------------------------------------- empty bill
emptyCartCode: 

mov ah, 09h
lea dx, emptyCart
int 21h         
jmp mainMenuCode 



;-------------------------------------------------------------------------------------------- confirm order

thankYouCode:                 





mov ah, 09h
lea dx, thankingAfterConfirmingOrder
int 21h 




mov al, 0
mov subtotalItem, al
mov subtotalAmount, al
mov discount, al
mov reward, al
mov finalTotal, al
mov selectedItemPrice, al
mov productQuantity, al
         
  
    
jmp mainMenuCode 

   


;-------------------------------------------------------------------------------------------- choice after playgame

playGameCode: 


mov ah, 09h
lea dx, playGame
int 21h   



mov ah, 01h
int 21h     
                  
                    

cmp al, '1'
je typeOfGameCode
    
    
cmp al, '2'
je finalBillCode

jmp playGameCode






 



 
;-------------------------------------------------------------------------------------------- choice after tyoe of game

typeOfGameCode: 


mov ah, 09h
lea dx, typeOfGame
int 21h   



mov ah, 01h
int 21h   
                  
                    

cmp al, '1'
je animalTriviaCode
    
    
cmp al, '2'
je mysteryEggCode


jmp typeOfGameCode

 
;-------------------------------------------------------------------------------------------- choice after trivia game

animalTriviaCode: 


mov ah, 09h
lea dx, animalTrivia
int 21h   



mov ah, 01h
int 21h 
                  
                    

cmp al, '1'
je triviaLossCode
    
    
cmp al, '2'
je triviaLossCode
                    
                  
cmp al, '3'
je triviaWinCode
 
                  
jmp animalTriviaCode                 
                  
                  
                  
                  
;-------------------------------------------------------------------------------------------- choice after trivia game

triviaWinCode:  
mov al, 1
mov reward, al

mov ah, 09h
lea dx, triviaWin
int 21h   

 
                  
jmp finalBillCodeWithReward                
                  
                                    
                  



                  
;-------------------------------------------------------------------------------------------- choice after trivia game

triviaLossCode: 


mov ah, 09h
lea dx, triviaLoss
int 21h   

 
                  
jmp finalBillCode                
                  
                        





;-------------------------------------------------------------------------------------------- choice after egg game

mysteryEggCode: 


mov ah, 09h
lea dx, mysteryEgg
int 21h   



mov ah, 01h
int 21h   
                  
                    

cmp al, '1'
je eggLossCode
    
    
cmp al, '2'
je eggWinCode
                    
                  
cmp al, '3'
je eggLossCode
 
                  
jmp mysteryEggCode             
                  
                  
                  
                  
;-------------------------------------------------------------------------------------------- choice after trivia game

eggWinCode: 

mov al, 1
mov reward, al

mov ah, 09h
lea dx, eggWin
int 21h   


                   
jmp finalBillCodeWithReward               
                  
                                    
                  



                  
;-------------------------------------------------------------------------------------------- choice after trivia game

eggLossCode: 


mov ah, 09h
lea dx, eggLoss
int 21h   

 
                  
jmp finalBillCode             
                  
                        



 
 

                  
;-------------------------------------------------------------------------------------------- discount   
discountCode:   

cmp subtotalAmount, 50
jae  sub1
      
      
cmp subtotalAmount, 20
jae  sub2
     
     
cmp subtotalAmount, 13
jae  sub3
      
      
cmp subtotalAmount, 8
jae  sub4


cmp subtotalAmount, 5
jae  sub5
             
             
             
;default:  
mov al, 0
mov discount, al
ret
          
          
          
          
sub1:  
mov al, 20
mov discount, al

ret


sub2:
mov al, 10
mov discount, al

ret


sub3:
mov al, 5
mov discount, al

ret               
               
               

sub4:
mov al, 3
mov discount, al

ret
                 
                 
                 
sub5:
mov al, 1
mov discount, al

ret





;-------------------------------------------------------------------------------------------- print no greater than 9 logic (00-99)                   
printnum proc
    push ax
    push bx
    push dx

    xor ah, ah      
    mov bl, 10
    div bl          

    push ax         

    add al, '0'
    mov dl, al
    mov ah, 02h
    int 21h         

    pop ax
    mov al, ah     
    xor ah, ah      
    add al, '0'
    mov dl, al
    mov ah, 02h
    int 21h         

    mov dl, 13
    mov ah, 02h
    int 21h
    mov dl, 10
    int 21h

    pop dx
    pop bx
    pop ax
    ret    
    
printnum endp






;-------------------------------------------------------------------------------------------- exit code


exitCode:
mov ax, 4C00h   
int 21h




