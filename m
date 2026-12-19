Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C1E8606A32D
	for <openvpn-devel@archiver.kernel.org>; Sat, 19 Dec 2026 07:11:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=kxreWPyO;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=SAzQyEpo;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=WEtJM1hW;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=U9hc9fjz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aiZY1nWUepKmhrHepOBel9PIUWlo/oArf2p4faZ0FUg=; b=kxreWPyO/2uIkq6QlN58p2Lenr
	As1ydV9sE6tv8GuIAPiAVpP4lR67sgjK6tI15x7osvHOaacdpKj4xWFhI5WLQdTDPCLlvduIFCuAt
	PK0zE3NvAIasLq+5NccguA7h3bQws3eXBPxVjmUYpiqF8NHjWB4z1T5+JrqJ1rjzMbhY=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeobL-000000003r1-1VFJ;
	Sat, 19 Dec 2026 07:11:31 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeobG-000000003qs-1RrC
 for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 07:11:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=H5GseI9G/oAX6RsSYoXpaHF/0+Hg9GdvFCeVfBgotF4=; b=SAzQyEpoyaesCxpVzH3azi+/OB
 aCNacYnroJLQheWSK2FZomFUzXvxlh1bXHcNpvCFVPATrSCwAOCK7DgnZ26uX5+MYb4eG4GjgT6Bv
 WjC9/HhwqRW/31OpOkUOOlVHDov9aIvtqJ5DTiQ4s84h0iDM6Deqm7zoJGkcWfyInIwY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=H5GseI9G/oAX6RsSYoXpaHF/0+Hg9GdvFCeVfBgotF4=; b=WEtJM1hWVH/5wJuOW4a5TIgOZu
 OxVrl8q5dUvEC5sWvhPf4Q+CcEkMIZHfN4F5b/SZqXue7F5jV8UM7L4/tfqDzPMEsixTNYUnpfm7V
 NtkxhEJJUlmgtkKHHFIVMAzzJQTBfuFWT/lr2BmIc5prWrfLYFMaLfMxgsBaL9nD09RY=;
Received: from mail-wm1-f43.google.com ([209.85.128.43])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeobE-000000004lR-41ea for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 07:11:26 +0000
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bbcb9bccf6so9159505e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 23:11:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797664278; x=1798269078; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=H5GseI9G/oAX6RsSYoXpaHF/0+Hg9GdvFCeVfBgotF4=;
 b=U9hc9fjz7w3AkNXZbLo+e+UoggDWNPceifN0oFD6GjZ//k+rILzrmY01fYoM2t/W8B
 U05CpOPSNaG5b6Hgx0EA+LTafvpYq2NtRuBXR9zCbfPK0N3EBbIsb2FXPI+hwBdRdUFb
 WA8cZv9jA5y/GzGxZApyQef1ABv/3xenDPxX8GiUgP29lyWP9gIjT+jJceWXvr5UfdLE
 fHOp4QhUYGL0YDBbkqeBWx1VazCz49BajWC4BFgvEByXe0Y8ce92KDLYFv1YUDBHP3lZ
 TWQeDjTO7f8svEruACaV0HJCkYGIgDMAEP05Dnxz36DsBVmJB0rmd4AQplCYFGh3LSOh
 P25g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797664278; x=1798269078;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=H5GseI9G/oAX6RsSYoXpaHF/0+Hg9GdvFCeVfBgotF4=;
 b=hi8N5DkOu2kQ0XhhZpfjvwbIS5FaTZzEbijhtGDGz+fby+lX3IySJhErItQ0tBuSm4
 wj9wQQCswjD+FoDzg6mC/yBmUnSL1Pjt+x5+imshN1H6+cZqH/eDvI9NxD9p/k0iL8IC
 AHDuOy3Jxvi66+9rQSlbtwKzTYND1G85Mfn1lbSGeyL4MY/r+g+xiuOBR5FdnGTelj73
 cUr1fZSkrpKJHCs6cpBibCGgJ8E/R/bd4xXtRLNqg5dhEWFcAfSzczNQz7mpwz5rdc0K
 dS1tnr5B5YrRD7VMGZ7wQkf/6h1iNf42gFz1g2K0/Lo2Gb7YtMBe/yM1CLnLe1NyMwF/
 h15Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHx82CHzwksgKmJKsCLOCdUPAG0pd83fvzV3IHGAX3x5B4oe9BR7bLKwu6MmSXmwpxiEqJK2VQzfaG5whLU@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEQ/j3WbdTnAJJGgVHQXIBXiF7APqM2SH/hPir06sij/to+PAdl
 RMPCATTB6/dpKTB7m1buIneOOpfbiTQTNcadmlJBuVQ0/a8RwYwIAuCekRIYbdrG3AbpG0MMDo8
 3SKFcqXI+gdWzTUKQNw0nP21b2U2JJ+RqSmQqqJpE5uKjc7RIIS13JIUacUhn4NHkXCCWHMs9jt
 JrZbjXtw==
X-Gm-Gg: AZFdTZdU/Oi2qHeI5m0cPWAnZqBkwxML9IDQ7pEFN1+ffcy5zTvuMQaimhEPcFAFY/9
 ehug7cuRKSG5pWQOkP2NT1k+Dx+BJptJOzy+aCs4vi0F80JLzZU5y+9JAy5Z+dxevlU1FHBI/fd
 vadpKRogSna8rKGbNKxWQbRrr8DoCwX4Mzp6MLhWEyMgsXp3lUY+Mv3AsM30HfuOT4aqJpur9Wx
 yQqMe05/aT+olOcb9XJPHBQmCCtUhinYibx4WtfAoOeyTJlRFHIF6vBo3sMdrX/l/bWjxe+E7Tc
 jjQIJ0crM6ooClmR4fVaK4DujVzwuUNpWFdrTeIiVZrDQ99/dSZh03dddMbXdJyvL85Pup/ycqh
 b9r90XIq4swiq/JDBRFcOz8fLOCruT+n694v8CnwXJ9uTHhicuIuaczLinGQ1r7W/prQkT1XFOL
 g+nxPTx7i7vX1q3DFqXQvYYoG7NmdWSvgXHfScOWJetuiT6kHK9cVn9oWa1gVYLSCnpGB3UTDVT
 ZL6fjQ0tGMAPu8tk0HejZTzwfHctqSSJVstwzJ8Fvdey0bH6ocO4MRyIWmF3J3ktpf+Avv9fQPP
 e4dLSmi6vkwoS7NjMJ934VovqA1Liqj4CGqeLffy/wICDOv6Et7BZdWvK34LLu7C5FQ3FtILv4E
 hgM5kqirsdtVPj6AaG2sa31xl2UoiBiN4ZKv0Tb4EbpZHrfzJVvUVEC2DGrnHLDTqa6Cz3JVC+l
 p1r01zUX5gc21l0sUsFi8oiYo0TwcqYI/w/qlZGw==
X-Received: by 2002:a05:600c:46ca:b0:4bd:8199:61f2 with SMTP id
 5b1f17b1804b1-4bdade63f8dmr50713685e9.16.1797664277915; 
 Fri, 18 Dec 2026 23:11:17 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee1cce81dsm1979486f8f.46.2026.12.18.23.11.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 23:11:17 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 19 Dec 2026 07:11:17 +0000
To: Hansaem Wi <hansaemw@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I9a85b3b9f9ec03e5684d02aec634acc13b8ee745
X-Gerrit-Change-Number: 2450
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2450?usp=email>
X-Gerrit-Commit: 793d4cf35900f023e6e24facede26bbeff715d8c
X-Gerrit-Comment-Date: Sat, 19 Dec 2026 07:11:17 +0000
In-Reply-To: <gerrit.1797643618000.I9a85b3b9f9ec03e5684d02aec634acc13b8ee745@gerrit.openvpn.net>
References: <gerrit.1797643618000.I9a85b3b9f9ec03e5684d02aec634acc13b8ee745@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjQzNjE4MDAwLkk5YTg1YjNiOWY5ZWMwM2U1Njg0ZDAyYWVjNjM0YWNjMTNiOGVlNzQ1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <8978e1e1377fc3fb20587605be02048a7cc58c85-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeobE-000000004lR-41ea
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: manage: Clear
 management command arguments after use
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= via Openvpn-devel
 <openvpn-devel@lists.sourceforge.net>
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, hansaemw@gmail.com
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============8464360425540175863=="
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8464360425540175863==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="T1PzORB0cEs="; charset=UTF-8

--T1PzORB0cEs=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Hansaem Wi=2E

R=C4=83z=
van Cojocaru has posted comments on this change by Hansaem Wi=2E ( https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2450?usp=3Demail )

Change subject: mana=
ge: Clear management command arguments after use
=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review+2


-- 
To =
view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2450?usp=3Demail
To =
unsubscribe, or for help writing mail filters, visit https://gerrit=2Eopenv=
pn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: =
openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I9a85b3b9f9ec03e5684d02aec6=
34acc13b8ee745
Gerrit-Change-Number: 2450
Gerrit-PatchSet: 1
Gerrit-Owner: =
Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openv=
pn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2E=
org>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Ger=
rit-Attention: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Attention: Arne Sch=
wabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Sat, 19 Dec 2026 07:=
11:17 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes

--T1PzORB0cEs=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Hansaem Wi=2E </p>
<p>R=C4=83zvan Cojoc=
aru has posted comments on this change by Hansaem Wi=2E</p><p>Patch set 1:<=
span style=3D"border-radius: 3px; display: inline-block; margin: 0 2px; pad=
ding: 4px;background-color: #d4ffd4;">Code-Review +2</span></p><p><a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2450?usp=3Demail">View Chang=
e</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To view, visit=
 <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2450?usp=3Demail">ch=
ange 2450</a>=2E To unsubscribe, or for help writing mail filters, visit <a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=
=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div it=
emscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><li=
nk itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2450=
?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div=
>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: I9a85b3b9f9ec03e5684d02aec634acc13b8ee745 </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 2450 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Hansaem =
Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-=
Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbo=
x=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &l=
t;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:=
none"> Gerrit-Attention: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<di=
v style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@r=
fc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: S=
at, 19 Dec 2026 07:11:17 +0000 </div>
<div style=3D"display:none"> Gerrit-H=
asComments: No </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes <=
/div>

</body></html>
--T1PzORB0cEs=--


--===============8464360425540175863==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8464360425540175863==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8464360425540175863==--

