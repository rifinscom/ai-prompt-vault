/*
================================================================================
Project: AI Prompt Vault - Smart Text Expander
Version: 1.0.0
Author: Rifins Dev
Website: https://www.rifins.com
Description: Quick access GUI for your most used AI/ChatGPT prompts.
             Select a prompt, click inject, and save hours of typing.
================================================================================
*/
#Requires AutoHotkey v2.0
#SingleInstance Force

; Application Metadata
AppTitle := "Rifins AI Prompt Vault"
AppWebsite := "www.rifins.com"

; Initialize GUI
MyGui := Gui("+AlwaysOnTop +MinimizeBox", AppTitle)

; =====================================================================
; PRO FEATURE: Make GUI draggable from any background area
; =====================================================================
OnMessage(0x0201, WM_LBUTTONDOWN)
WM_LBUTTONDOWN(wParam, lParam, msg, hwnd) {
    PostMessage(0xA1, 2, , , "ahk_id " hwnd)
}

; Application Interface
MyGui.SetFont("s10 bold")
MyGui.Add("Text", "w300", "Select a Prompt Template:")

MyGui.SetFont("s9 norm")

; Prompt selection list
PromptList := [
    "1. SEO Article Outline", 
    "2. Rewrite for LinkedIn", 
    "3. Summarize Data", 
    "4. Generate Clickable Titles"
]
PromptDropdown := MyGui.Add("DropDownList", "w300 Choose1", PromptList)

; Execution Button
MyGui.SetFont("s10 bold")
MyGui.Add("Button", "w300 h40", "Inject Prompt (Copy + Paste)").OnEvent("Click", InjectPrompt)

; Credit Label & Link
MyGui.SetFont("s8 cBlue norm", "Inter")
MyGui.Add("Text", "Center w300", AppWebsite).OnEvent("Click", (*) => Run("https://" . AppWebsite))

; Execution Logic
InjectPrompt(*) {
    selection := PromptDropdown.Value
    promptText := ""
    
    ; Set text content based on Dropdown selection
    if (selection == 1)
        promptText := "Act as an expert SEO copywriter. Create a comprehensive, LSI-optimized article outline based on the following keyword: "
    else if (selection == 2)
        promptText := "Rewrite the following text to be highly engaging for a LinkedIn post. Keep it professional, conversational, and add relevant hashtags: "
    else if (selection == 3)
        promptText := "Analyze and summarize the following data into a 3-bullet point executive summary: "
    else if (selection == 4)
        promptText := "Generate 5 highly clickable, SEO-optimized titles for a blog post about the following topic: "
    
    ; Empty clipboard, fill with new text, and Paste (Ctrl+V)
    A_Clipboard := ""
    A_Clipboard := promptText
    ClipWait(1) ; Wait until clipboard contains data
    SendInput("^v")
}

; Handle application close
MyGui.OnEvent("Close", (*) => ExitApp())

; Show GUI
MyGui.Show("NoActivate")
