# Wkars Repository

This repository contains three related .NET projects for a family-oriented web and chat experience built around an ASP.NET Web Forms site and Silverlight components.

## Projects

### 1. Wkars

Short description:
A Silverlight chat client application that provides real-time style chat-room UI behavior (messages, user list, login/logout flow) and consumes SOAP web services.

Tech stack:
- C#
- Silverlight (XAML)
- .NET Framework 3.5
- WCF/SOAP service references
- System.Windows / System.ServiceModel APIs

### 2. Waingankars

Short description:
An ASP.NET Web Forms web application that hosts the family portal, including login, chat room host page, calendar events, message board, photo album links, and site navigation/help pages.

Tech stack:
- C#
- ASP.NET Web Forms (.aspx, code-behind)
- .NET Framework 4.7.2 (upgraded project)
- ADO.NET / LINQ to SQL (DBML)
- SOAP (.asmx) web service endpoints
- AjaxControlToolkit
- Google Data APIs (Calendar)
- HTML/CSS/JavaScript

### 3. FamilyShowLib

Short description:
A shared Silverlight class library containing reusable domain/helper logic (for example story persistence and serialization support) used by client-side components. This will show a family tree view using Silverlight UI.

Tech stack:
- C# class library
- .NET Framework 3.5
- Silverlight class library targets
- XML/DataContract serialization
- System.Windows document/text APIs