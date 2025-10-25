<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="GeneralAdmin.aspx.cs" Inherits="centerfeedback.GeneralAdmin" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>General Administration Feedback</title>
    <meta charset="utf-8" />
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f8f8f8;
            text-align: center;
            margin-top: 60px;
        }
        h1 {
            color: #2c3e50;
        }
        .emoji-container {
            margin: 30px 0;
        }
        .emoji {
            font-size: 45px;
            margin: 10px;
            cursor: pointer;
            transition: transform 0.2s;
        }
        .emoji:hover {
            transform: scale(1.3);
        }
        .selected {
            transform: scale(1.4);
            border: 2px solid #3498db;
            border-radius: 50%;
            padding: 5px;
        }
        textarea {
            width: 60%;
            height: 120px;
            padding: 10px;
            border-radius: 8px;
            border: 1px solid #ccc;
            resize: none;
        }
        input[type=submit] {
            background-color: #3498db;
            color: white;
            border: none;
            padding: 10px 25px;
            border-radius: 8px;
            margin-top: 20px;
            cursor: pointer;
            transition: 0.3s;
        }
        input[type=submit]:hover {
            background-color: #2980b9;
        }
    </style>
    <script>
        function selectEmoji(element) {
            const emojis = document.querySelectorAll('.emoji');
            emojis.forEach(e => e.classList.remove('selected'));
            element.classList.add('selected');
            document.getElementById('<%= selectedEmoji.ClientID %>').value = element.innerText;
        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <h1>General Administration Feedback</h1>
        <p>Please rate your experience:</p>
        <div class="emoji-container">
            <span class="emoji" onclick="selectEmoji(this)">😄</span>
            <span class="emoji" onclick="selectEmoji(this)">😊</span>
            <span class="emoji" onclick="selectEmoji(this)">😐</span>
            <span class="emoji" onclick="selectEmoji(this)">😕</span>
            <span class="emoji" onclick="selectEmoji(this)">😞</span>
        </div>
        <asp:HiddenField ID="selectedEmoji" runat="server" />
        <p>You can also add a comment below:</p>
        <textarea id="txtFeedback" runat="server" placeholder="Type your feedback here..."></textarea><br />
        <input type="submit" value="Submit" />
    </form>
</body>
</html>