Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60734606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:51:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=iGwAxQQO;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=UYo2gT8t;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=TrrQuPaX;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=X8l/GIlt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WIcKuqNkFAdvPhj9S3FlEduBwLFNd/VscyiT6gXYEMY=; b=iGwAxQQOGVIH6ZLxo+G+2tq1X5
	VRzB0i+jbJRuQ2oUZrPWHkzpuxP4NepCtLudSwvFsMNypRnn8vKMzzikzjtnVo149GeY4ToHWl8Td
	bTtgcW1y7aDxDkw/kTtf+33vbN407RDwJELZh+0Lns9RsF8BmglTnNv+r/OpKE3xsHkA=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYR4f-0000000059X-0Gun;
	Tue, 01 Dec 2026 16:51:25 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYR4d-0000000059J-3RbA
 for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 16:51:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=2XFuvzJq5ET8LVfoeC5MSdvzxO753X3G4uSCp4wbWfs=; b=UYo2gT8t4ybyHjWPSRsV8SS0+F
 qO6WtqbznUxVIoq9Dq/claQdlKfwyfEEX8OW7cCIevgFe/Z9C+lQsZfcihv5t8/f8Egea0+F3JJ1g
 A2ewt5ffty94yl9xSsm4sVs6d+B//tT/9fWmrQ7Q6gevL0A3hc4WcxP7yNDHhIvncZ/c=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=2XFuvzJq5ET8LVfoeC5MSdvzxO753X3G4uSCp4wbWfs=; b=TrrQuPaXhz2URYkRBI9lN6xdHR
 uR9/R2VlIuxMDg9l27IGms81US+b2sVDawSwHfyECQOr5qJoBHSAJAgnxFlm8Au3Kb95ZRfY7xl9V
 f2RZF6CIu6jichoqXi7B//t/8ymXf2cpLoy6P9uCO2lidtkes3qXtX6i8vlN8lCLm2Uk=;
Received: from mail-wm1-f51.google.com ([209.85.128.51])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYR4b-000000003DX-0yrv for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 16:51:23 +0000
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4a5177d78c7so124020045e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 01 Dec 2026 08:51:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796143875; x=1796748675; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=2XFuvzJq5ET8LVfoeC5MSdvzxO753X3G4uSCp4wbWfs=;
 b=X8l/GIltQyZk5YSGe3htiCO236box6lnw7XFo/E9UHIq2bEmPrOZJKe1mjWVAnj2GZ
 dgqemeY2LEdZ6CQoH/aCZYGd/NJCSE/8feANBrBcMnq/MGXKR3mFf1cwDovROBqUmUqs
 0DNNNzIQW6lcwLPlBuWCJr8aSmwpahOwOoivF7mpn5AwCm8KYwWm43kxAc8S6x5kriBl
 uH/ex0EEhjcNssxZnCwXZiSV0R1aaMdLc1Nex6gJuLuaNewBUeZLSi8gYK42hFZtIh4x
 e8NYCoFkIeWqn+TZnyC0bk62qxWSLIa3AbjneXDdqjPHzJqG3nyoCZFemYPnl2EEohoH
 Sqeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796143875; x=1796748675;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=2XFuvzJq5ET8LVfoeC5MSdvzxO753X3G4uSCp4wbWfs=;
 b=XoR0veQNNVF/jk+3+x8aseiKRMAp7ZGVJT+xf6sjw9pwZqOEwFy6wK6utfHYzCITFv
 in/+iuQbwUNvCYZTnND0ZAFyfpFi3aI9OJYx/Y7Cf2V7m7kgoWvAj57uBodSOugjVHfu
 3upwskHJmWiNNreSATCVRITYr8G5vTwAQ8t/QolpwwSYi2pFiPNTXFktzP7nogAju4HM
 o/qy5yHZ+U0ZFxQ1VxG5o93HEfA0gN7dpTeslShTmVDfkDwlMuxxSY1wZi3a5uCIopWf
 pjbRgrb5JBxnPB6xIl8RfRiqNmCzQ9XdK2Xzl2vbBVxvwok7dceOuy0z/IprwN+XvYgf
 axcQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGIT6RLCQ4kRN0PqocxXBIZcHMU5zqNYHPC9mPFoZEywRYHpzgfIfnXHlfN1ph7fYAd10EvFfzuvfIvcfUu@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/JJnpRdWQBzdMUN+eLE20OqhWQcmI39cuqI1Ya+vZ6cJE48TKJ
 DZYuplO/Rv4QvhnCYl5SS/GORby35279jNCEwDn23tooAeaYJ55bfsRu09d65lpirvzAoQ/onBm
 xgEdDp+OYrrTaL9A2E7hTKafO1YprLT7QikDpqE2e37zmllJC3HHje7FQZHLCNVo9yZZK
X-Gm-Gg: AZFdTZeB6jeHEAjHzByGd1XwTKftwrWWS8Z7ZC7npDQG/sWSJL4aMlrL0VwVvmT9fJ2
 EMSnSq6dwkj3P57T1eGA3HOrZnZO9q9vgNd0HoWqDc5NEq0fgCaIyEiTkYhrgU7pVv/Up9Jylkj
 a2nxvKY3CjVl4XXyqj9TE4ncUegm1tNx+FHmVevYMaZQfX+dGPW+UKdHKV/5dEFYVesiQZCyQmo
 B2Xe9TN85sYU3E6YGgqkY7YhvX+sH5ZGMyqFTzOuBR03ej099c3nM1z4HG8BbPMVG4cnlDe7T+M
 lv9wnJcHhdmxUXqB/4Pm22Ga5tJTdESPw65dAw3k/4be66AdA6foKcRG1DJD3+W4/+L4I6aG8y0
 oYJ/bvMlDgSPhzIrTOIrsnebuuBqfouUOG0j2iYAauGbUKQaaxt5gsGAXbcbSzdiKNBu1IzuoBn
 bWBA8O13Evt3R0swQqgURWhi1QynFcAlX1hP3Pw+Hg6abt5Y3u33qaDok2Q8o43d8liScMJcYdn
 949opzmOB/jOGNvOYqY2BJnFeemamzhRN6c7yuC6MUghOovPpTbQ96yVnCzNGHl9JkrPSGAzGjT
 5IcIM1hSAgwIS6QgNzP7AKqhgJdVMXUP2o7i58pSj7XkBTFRIpIUeZGuumMpu2q67f/JByTdKjz
 rPaTr4oBQDNuopv9whzm4x5rOn09VbZh3xhkDI6ojO4RGhoWYorgsMtmCWdvgcLxw3Y+L7Qc7mV
 BcsfDgq9dt70zMRKk=
X-Received: by 2002:a05:600c:8210:b0:4a2:1a:a116 with SMTP id
 5b1f17b1804b1-4bb887865b5mr756319925e9.0.1796143874570; 
 Tue, 01 Dec 2026 08:51:14 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ad6403fdbbsm60621306f8f.15.2026.12.01.08.51.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:51:14 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 1 Dec 2026 16:51:12 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I473c876cecffb4d057f6ffb23e50c3274de95989
X-Gerrit-Change-Number: 2381
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2381?usp=email>
X-Gerrit-Commit: cee47b0a2255336e6cb6f938ce093fe4f060c810
X-Gerrit-Comment-Date: Tue, 1 Dec 2026 16:51:12 +0000
In-Reply-To: <gerrit.1796058651000.I473c876cecffb4d057f6ffb23e50c3274de95989@gerrit.openvpn.net>
References: <gerrit.1796058651000.I473c876cecffb4d057f6ffb23e50c3274de95989@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDU4NjUxMDAwLkk0NzNjODc2Y2VjZmZiNGQwNTdmNmZmYjIzZTUwYzMyNzRkZTk1OTg5QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <e12fa07e9cef38b314f1fb2231101d3c90dcf701-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xYR4b-000000003DX-0yrv
Subject: [Openvpn-devel] [S] Change in openvpn[master]: tapctl: Fix sign
 conversion warnings
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Frank Lichtenheld \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============9175648767639241268=="
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============9175648767639241268==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="2Bnh9ahud8w="; charset=UTF-8

--2Bnh9ahud8w=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Frank Lichtenheld has posted comments on this change by Frank Lichtenheld=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2381?usp=3Demail )

Change=
 subject: tapctl: Fix sign conversion warnings
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2:

(1 comment)

File src/tap=
ctl/tap=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2381/comment/9d6df=
bde_722c9c5e?usp=3Demail :
PS1, Line 381: get_reg_string(_In_ HKEY hKey, _I=
n_ LPCWSTR szName, _Out_ LPWSTR *pszValue)
> This returns Win32 error codes=
 (`ERROR_OUTOFMEMORY`, `GetLastError()`, =2E=2E=2E), not registry status=2E=
 [=E2=80=A6]
Done



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/2381?usp=3Demail
To unsubscribe, or for help writing mail filters, =
visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageTy=
pe: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id:=
 I473c876cecffb4d057f6ffb23e50c3274de95989
Gerrit-Change-Number: 2381
Gerri=
t-PatchSet: 2
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Ger=
rit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: R=C4=83z=
van Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-deve=
l@lists=2Esourceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvan=
c@mailbox=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg=
>
Gerrit-Comment-Date: Tue, 01 Dec 2026 16:51:12 +0000
Gerrit-HasComments: =
Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To: R=C4=83zvan Cojocaru <razvan=
c@mailbox=2Eorg>

--2Bnh9ahud8w=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Frank L=
ichtenheld has posted comments on this change by Frank Lichtenheld=2E</p><p=
><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2381?usp=3Demail">Vi=
ew Change</a></p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0=
;"><li style=3D"margin: 0; padding: 0;"><p>File src/tapctl/tap=2Ec:</p><ul =
style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 =
0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2381/comment/9d6dfbde_722c9c5e?usp=3Demail">Patch Se=
t #1, Line 381:</a> <code style=3D"font-family:monospace,monospace">get_reg=
_string(_In_ HKEY hKey, _In_ LPCWSTR szName, _Out_ LPWSTR *pszValue)</code>=
</p><p><blockquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; pa=
dding: 0 10px;">This returns Win32 error codes (`ERROR_OUTOFMEMORY`, `GetLa=
stError()`, =2E=2E=2E), not registry status=2E [=E2=80=A6]</blockquote></p>=
<p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;"=
>Done</p></li></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2381?usp=3Demail">change 2381</a>=2E To unsubscri=
be, or for help writing mail filters, visit <a href=3D"https://gerrit=2Eope=
nvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=
=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" it=
emtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2381?usp=3Demail"/><meta itemprop=
=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:none=
"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"> Gerrit-P=
roject: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master <=
/div>
<div style=3D"display:none"> Gerrit-Change-Id: I473c876cecffb4d057f6f=
fb23e50c3274de95989 </div>
<div style=3D"display:none"> Gerrit-Change-Numbe=
r: 2381 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div =
style=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenhe=
ld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schw=
abe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> =
Gerrit-CC: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Es=
ourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: =
R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"dis=
play:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&g=
t; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Tue, 01 Dec 202=
6 16:51:12 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: Ye=
s </div>
<div style=3D"display:none"> Gerrit-Has-Labels: No </div>
<div sty=
le=3D"display:none"> Comment-In-Reply-To: R=C4=83zvan Cojocaru &lt;razvanc@=
mailbox=2Eorg&gt; </div>

</body></html>
--2Bnh9ahud8w=--


--===============9175648767639241268==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============9175648767639241268==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============9175648767639241268==--

