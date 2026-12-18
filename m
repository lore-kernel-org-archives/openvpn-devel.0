Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EA8F60A261D
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 15:12:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=IQr20Dfi;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=RAZvDw1j;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=AeVV+eHY;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=GM+KoaCO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XnXtlNmcg+TygxL5reCkADJkBNgyiZPVTeKIn1aCCW4=; b=IQr20DfiLA3YfkCMVedfN+vZ7g
	f9rhzf8XRXxo9Vz3UU/MPS6f0LMQrpDjFR3HQKumbe9UNy84WZFJT9WQIzJpYigydhjSXQJcibpqt
	9cDBJfzcqgOTpNKkR+N0y2wwhfyGnfFSibLt+aV9HnBlV9Z5DeaUPh5lf2D2AgqOf5L0=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeZdO-000000004l7-1TLd;
	Fri, 18 Dec 2026 15:12:38 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeZdN-000000004dK-1HjC
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 15:12:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OQxc0w9KuOtlKq5Ze2jtHxLdBYJAka4cjenpMcPCiKs=; b=RAZvDw1jbvcwrK+p2rVkS4EQf2
 lLTOeuOOrwxmCwXBQySwNJWhXtUQVh39UoQDEsE1puLunKUX3qQyNdcEo2Odw8hYzUl/27sAkH5Ud
 Hvx6+lRwv/jaPONWIZ0GWVrG9L/Jl4A9zV5Cl7lYXRsCPjEvBYRh6nxbQd7Zw6lbaSBs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OQxc0w9KuOtlKq5Ze2jtHxLdBYJAka4cjenpMcPCiKs=; b=AeVV+eHY2gCNl++KLZHhAzm5ve
 0sBWGdRAfT1Nvtm8EXemDZMW7Ke0uieRhPIrtyI3InoZKxthrlTPs4JFuILqfdA0cWI4dKQTUkSpH
 HsLd1Zl7+sjgaOBLfVybt/PzgmFcckcY1UGLPTODhnrKoljakiCQ0bUaOY9uPYDTK1+8=;
Received: from mail-wm1-f45.google.com ([209.85.128.45])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeZdC-000000007QA-3AZh for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 15:12:28 +0000
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bd84544573so16041845e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 07:12:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797606740; x=1798211540; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=OQxc0w9KuOtlKq5Ze2jtHxLdBYJAka4cjenpMcPCiKs=;
 b=GM+KoaCOQYGXlxP5PO27Wv2OW1wcmUKLKKW/t/on4HmVQqTy61RavRclNdyfDHxXMy
 Cx34aeEsyhkbndbqFH98FwVWLhdGbEYtgoLgglLl74/oKNSt/HG8Fav3a9sU8nVj1v1j
 JC3QYVVxo82h5gNsHxEBQAx2FuaSmhRZJG4Kt1/iKveJcZe7I9twnVO1pCT2kZtGZPj+
 bA5rYE5myHWaguCgratpjJ2SxzwYtUZC4ZyRLVntHP04CsGn63cZJP7D21w/TEb6sfqW
 hiHBV2A3PQ/fXcFBmolst9FrPlxx+F3UKLJZZ4a4YT4UZuw5pObZzt8iVnnilcWsj3vO
 rXqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797606740; x=1798211540;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=OQxc0w9KuOtlKq5Ze2jtHxLdBYJAka4cjenpMcPCiKs=;
 b=qLC2m1KdpkDY4cAnEw6qolFDiV62yNboZh9jl0jtch7UBAHOsAUE4jtLTdx+zNaF4v
 VlTIK+X0J5QD7bUb7O6rdhKM7cvmWmZ8qFAsYE3FeL/Go3AB/buWHYcapD1EDnoUGs7/
 A4d6HTKDkk+N28wbc08q7EHa9yoOt0TKJupxB+IA8N10ARrhgRTujHnbtuhGwi8S/PNA
 a5AuFFiBjP6y1RKJI7J+1i7c8PDkW3PhOwWDt15Q12M85A1eZ8opMkf0VaJLsgcNEvvG
 TVMA83eTF5dv8c2AalV13xS713X8bNCNslRp+H/DMoZNkMuk1OseoLmBM1y7XmO2IT/Y
 vjGA==
X-Gm-Message-State: AB4q+uHRbCFkIGzfc8CNqyssQvkNEZl7XWqbV+uVwj1Vr0i6SVL5KGiO
 /NVoV9Zt18noobPFvD9hBV/8qWeJ1IUefWfMy6fRLF4DszbCUyCgo/Di1So+lX5BDcA9So77Eih
 mtop3L2KLpmJby6ZyRmBh5RknZl+I4znU1i4K1yqwfeffJwFx1Uwz6Txp418UK0klrC9t
X-Gm-Gg: AZFdTZfe65XorvTt28QvnEvRW82G6C7ndPuP+RU/7GuEOsb4ESDoD6BnCKwX8c8hWSw
 NFgwDUmXqqtbRDIaRCG861AaITqmyV55O/1hx0rFtF3pe/5w7ghYvfy9zKEbAMyBVY0/IDGCkZU
 /r3JqESe1xwIRLhdfDiATC4RwzSJ5QeXpDAmCfNsD3+o19nNNXVegwGP/WMW9gr2Lt2RUTD83wW
 VfMbJDmuzHtlI3J9WQ2qpsztUZjcka5wHR3FOfJgI6dfiaDipDYgbTQfRkEf6KFUMg2vq4rpCvM
 L7LWHOSyuTqk0czt3BNA9xeQT4zAYzN5IXZFSFdEKL9zQkdMVXC/uSgeIBjneh9gWrnOPVwXvE9
 1zjYEhWd7p8RsmUmck/swcxH3xx8ds9K9YkiDcn56KG7hlPtr2a1ZruyAo4dM+u5VJd6/eOz3IM
 os2+lBJIpmAHssTT8kFtrvytHLrPATbLwHQ/OId405TAhU4w8ewvBNAM/hVqm4+NO3perAerzwu
 6QgElV99nV/0856Om9tM8NKDRfPAsPiFUVgTOQ7trMyYJdWXkhyBJdHdfLSVVPSbTGgrcBZZ0kT
 wlLL2cqTGTvCrQeeyQ3ce6yyBPuE8JIkIXzM+OO7evN3+RFgr1SS8iWDDpyYpmqxjYAdX1InnN5
 cdQvyRA6eyH1GV0NYlbiHi/3tr3jMFMil4E4NuYmGPe4jwGLfCGGz7H/N7fjYOkeCSeI/b6eX3f
 jRoOsZvPj0TOgQwqjunJx8f4l/SxdiRPSwQHw2Ng==
X-Received: by 2002:a05:600c:4e13:b0:4bd:a1a5:d500 with SMTP id
 5b1f17b1804b1-4bda1a5d669mr83774155e9.21.1797606739955; 
 Fri, 18 Dec 2026 07:12:19 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda46d0a27sm33756825e9.4.2026.12.18.07.12.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 07:12:19 -0800 (PST)
X-Google-Original-From: "buildbot (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 18 Dec 2026 15:12:19 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: combinedCheckStateUpdate
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: If1b6e290aa058ba7fc3efb5b94ae40f4e2fca5d1
X-Gerrit-Change-Number: 2446
X-Gerrit-Project: openvpn-rfc
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn-rfc/+/2446?usp=email>
X-Gerrit-Commit: cdcd03463afdbd360166c324d3d0822fb7f24b92
In-Reply-To: <gerrit.1797606712000.If1b6e290aa058ba7fc3efb5b94ae40f4e2fca5d1@gerrit.openvpn.net>
References: <gerrit.1797606712000.If1b6e290aa058ba7fc3efb5b94ae40f4e2fca5d1@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjA2NzEyMDAwLklmMWI2ZTI5MGFhMDU4YmE3ZmMzZWZiNWI5NGFlNDBmNGUyZmNhNWQxQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <0f3e350c43d42b239674b8fb9ad068fe558469d6-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeZdC-000000007QA-3AZh
Subject: [Openvpn-devel] [S] Change in openvpn-rfc[master]: Add special
 AUTH_FAILED message to indicate missing ACC support
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "buildbot \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: yura.darnobyt@openvpn.net, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "buildbot \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============8606050893928306279=="
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,WEIRD_PORT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
Message-ID: <20261218151219.BoDzqwB9JmwTHpRvjXq9puuAnoRLrI8cjswznWrOMWA@z>

--===============8606050893928306279==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="TorjItt5eB8="; charset=UTF-8

--TorjItt5eB8=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

The combined check state has been updated to SUCCESSFUL for patch set 1 of =
this change ( https://gerrit=2Eopenvpn=2Enet/c/openvpn-rfc/+/2446?usp=3Dema=
il )=2E

All checks:
Successful: ubuntu-2604-openvpn-rfc

Change subject: A=
dd special AUTH_FAILED message to indicate missing ACC support
=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E
-- 
To view, visit https:/=
/gerrit=2Eopenvpn=2Enet/c/openvpn-rfc/+/2446?usp=3Demail
To unsubscribe, or=
 for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settin=
gs?usp=3Demail

Gerrit-MessageType: combinedCheckStateUpdate
Gerrit-Project=
: openvpn-rfc
Gerrit-Branch: master
Gerrit-Change-Id: If1b6e290aa058ba7fc3e=
fb5b94ae40f4e2fca5d1
Gerrit-Change-Number: 2446
Gerrit-PatchSet: 1
Gerrit-O=
wner: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <o=
penvpn-devel@lists=2Esourceforge=2Enet>

--TorjItt5eB8=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>The combined chec=
k state has been updated to <strong>SUCCESSFUL</strong> for patch set 1 of =
this <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn-rfc/+/2446?usp=3De=
mail">change</a>=2E</p><p><u><strong>All checks:</strong></u><br><strong>Su=
ccessful:</strong> <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=
=2Ein:8010/#/builders/684/builds/2">ubuntu-2604-openvpn-rfc</a><br></p><p><=
a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn-rfc/+/2446?usp=3Demail">=
View Change</a></p><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2E=
net/c/openvpn-rfc/+/2446?usp=3Demail">change 2446</a>=2E To unsubscribe, or=
 for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"=
http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemty=
pe=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn-rfc/+/2446?usp=3Demail"/><meta itemprop=
=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:none=
"> Gerrit-MessageType: combinedCheckStateUpdate </div>
<div style=3D"displa=
y:none"> Gerrit-Project: openvpn-rfc </div>
<div style=3D"display:none"> Ge=
rrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I=
f1b6e290aa058ba7fc3efb5b94ae40f4e2fca5d1 </div>
<div style=3D"display:none"=
> Gerrit-Change-Number: 2446 </div>
<div style=3D"display:none"> Gerrit-Pat=
chSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Arne Schwabe &lt=
;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-=
CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

<=
/body></html>
--TorjItt5eB8=--


--===============8606050893928306279==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8606050893928306279==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8606050893928306279==--

