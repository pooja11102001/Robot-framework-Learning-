*** Settings ***
Library     SeleniumLibrary

*** Test Cases ***
ScrollingTest
    open browser    https://www.countries-ofthe-world.com/      chrome
    maximize browser window
    sleep   5s
#    execute javascript    window.scrollTo(0,2000)
#    scroll element into view    //a[normalize-space()='Free online courses']
     execute javascript    window.scrollTo(0,document.body.scrollHeight)
     sleep  2s
     execute javascript    window.scrollTo(0,-document.body.scrollHeight)