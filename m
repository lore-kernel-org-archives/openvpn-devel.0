Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2733606A31A
	for <openvpn-devel@archiver.kernel.org>; Fri, 25 Dec 2026 14:13:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=LLLdlcOd;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=CeQvvpwV;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ZakOLxlK;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=RBztH+G+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/S2j/y09iDANlhO71/dllSJIVak+6lLKvOr2biTXVE4=; b=LLLdlcOd6DrjAnFNEoCMjI4DSJ
	Cy/+4Waislm97Yb/FXWrPYN6HXVdNXb7WH/BgrmbJ+Um0YFzGV80bpRBMqZ0kphycbG6BZNi9UB9N
	89wZPxmS5v+31dQlY8tWFVz4D/+EWVVefZvcf3vrx8zsv/XtIixANVaTKpt0xaWLNl40=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xh62y-000000003cm-3ofW;
	Fri, 25 Dec 2026 14:13:28 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xh62x-000000003cb-3Tpa
 for openvpn-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 14:13:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=QR8DhH2/Ece0jdagb2yXMMWuA29uj9Mp2DQSNbKHeNk=; b=CeQvvpwVnwgD4WD1ZEJbfR2Umq
 fe/+qo1f1u5zxoPfQT3pRt137hgMSawythVGXQ8xOZJ2eh/cXySdZ1P5sC6y7qGxczm3ZxR1LL24J
 fABGV+xuxA8KBjVqMEIpLAbc+5wlsHQfOyoe9gZfSxcXLmB6Kj+SJ/PoB239NorPwFvQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=QR8DhH2/Ece0jdagb2yXMMWuA29uj9Mp2DQSNbKHeNk=; b=ZakOLxlKCd4ATDGwvoA4Vb2/HA
 9ariMYHAclU4pHDVsIulP5fD3FmoD9A8utCDtzr83/SVv36xZvAdMitLv7dHYqv3UsdknxyQhj8BI
 v2w+C8ZY6iDsvHIm7jTxKZzRcG+chs2/yrz2KjPPLSUxgqtapYQr4veVrjomkT0V+nUI=;
Received: from mail-wm1-f51.google.com ([209.85.128.51])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xh62x-000000006hk-133g for openvpn-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 14:13:27 +0000
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bd8c5f3c53so25379635e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 25 Dec 2026 06:13:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798208001; x=1798812801; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=QR8DhH2/Ece0jdagb2yXMMWuA29uj9Mp2DQSNbKHeNk=;
 b=RBztH+G+p8o/plWOcDKpWWz0FLIwK0r3ZCEN1oibk1x/Br063Q29Ou/lTYJEYEy4a7
 pox4HASpD/0YAAbW857RCop3dSSrft0NDjs9oO43QbYUmQYovnYN4bQ8kNUXkE0J7PEq
 bu2UxpIRMp9WEK/fYNpr5bsrzqwVXyKcl6xf0Xt8ON5N3AHR3VwHwI0GiIsSc6GvoNrb
 Wj812AStApSfofBvFWD79AiHVZImZddSpxOGfNKbXQYYoJcRzlaHulg6zbXF0wjMUFYP
 YSMRVIEvteuoRTBtkNQb3kxx1vFOZalfaVVCyCN/0/WidzDL+ZjsD09D/ZvKHQtW/fjD
 4GIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798208001; x=1798812801;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=QR8DhH2/Ece0jdagb2yXMMWuA29uj9Mp2DQSNbKHeNk=;
 b=TTyzlw4ntA7dbG2U0TOfyxSwI1X4O0YfGOOTBFQvwMybt4ouzGZnDAs2DcY6/cM09b
 s3ePE6r35+PUOuVYR46LUjxyJFvHcewDYp2rHy1i71dRx8HdHMhsI8ft0UQ+0Egx+FA7
 ftEGi8F4mY1uVVRsLhPClFAfzFr1WevzH93hlBS2lR+iqYzUjQVqfHbre88Aw0oBtbjU
 qrv3ghdg1IEolJ2sjSUR7/VMDIlGSApwAFYyb8DnGb4xVdKnZX6kk+BIjdrvyrmvl5BO
 5HSG6nBVXDptQlhVedJM/9wmz128KUxSnpoT+NxATi0qpzR4+Rvetw1NbFoHFXt+NT/R
 NAKw==
X-Gm-Message-State: AB4q+uFlAc5ZH/2rpkuOZuu+yZGSfylSp99AE2LEzP95hKewFQgsVNOO
 Cbv4oW0zD9yYtFa7j2upo+AS2ZxUHtpI6/T86JKvq1JEbpMtzUe9RrrM/8/wjAraf50pa8HoKDI
 q4m1JzivdWJC3wkA8mjdtsyKraR5iFeqrVNDPzaJbJBiRdyzC+85+MaStfZ/LjtCUAYZ1p5//MF
 r249PW+w==
X-Gm-Gg: AZFdTZdckHZHQowEqMPZoBub/BYikQzRbkjYtvWbI9mp+rRYajK46H2DozQ6N3lKVYE
 floXHFcUCcbs63Y7VeG5cgwL57stU3/tPeQGTzCnW5ftf4U7BPdK51ebl05N2RyHpIgm6Z1IGkY
 cN8UsiMPcuHJcohr8jciVYEcHpx0FPqgjQMwknIYoXkne15UyM2ZoKYh2OWhm+UMldE+NllJZx4
 MzH3SbNG4xigLR1DD4aMYBfbsLTlqw8IE1i7zRhRVs43E96VvpkojoTcPA3h7VqCzqaiDRcFi7A
 Xw3UssgUMQbXGS78FXur13dKp2wzgCzPxtS+LhHCJAa5Q1otyAzQAztq5L0VPpao//MMKFmSOWC
 8aISGMy/d2sNvyZp5vdEEAl6YcUYHBBn9AxzjnxUr1i9713fKzoYhRrb+j7z72x/qCz+KNWzMCo
 yZwfqYFdQ9vlmWBmj66etbvgasIRNwd46fz6HuJdZyIYma9i1RJjBlGg6x5Yt8IYSOP7nxCPLki
 LwESokttYnDfvZWti9K8WmUWYny9nfnXIrFZXiRV+8VenNNFanBOpg8tqBY+lx2R+yBD6Qxpsf4
 P34MlApDbpNvaQHgkwB43mut1lU/qswGuSkHlbkJ2pz7CjPMcRllr0bs0/AKqjhty86trxUXnvQ
 m3C6KX8ujM0U+GVgKLJDrMn7gD9DQEV57Txt6COK3JQtQ65yqhXslFw7HupnhT1mhvxKg+FvzQ0
 9CbSgnIi9KW8pIVwFnTzAlEfuBUhCUKeZ/Z/CK3g==
X-Received: by 2002:a05:600c:e551:b0:4bc:450:d973 with SMTP id
 5b1f17b1804b1-4bdcf8c0f65mr152837535e9.13.1798208000505; 
 Fri, 25 Dec 2026 06:13:20 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5f32ab1sm552947795e9.3.2026.12.25.06.13.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 06:13:20 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 25 Dec 2026 14:13:19 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I13a916207869a84b609909497eb7090517824226
X-Gerrit-Change-Number: 2478
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2478?usp=email>
X-Gerrit-Commit: 9bdea7ad428fcb8a639e1d497e6f3603baaf9753
In-Reply-To: <gerrit.1798206914000.I13a916207869a84b609909497eb7090517824226@gerrit.openvpn.net>
References: <gerrit.1798206914000.I13a916207869a84b609909497eb7090517824226@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MjA2OTE0MDAwLkkxM2E5MTYyMDc4NjlhODRiNjA5OTA5NDk3ZWI3MDkwNTE3ODI0MjI2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <f29c2487f40f58df8b2d5c611eaef74d2015f8cf-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xh62x-000000006hk-133g
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: Do not allow
 compress migrate to be pushed
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Arne Schwabe \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, openvpn-devel@lists.sourceforge.net,
 razvanc@mailbox.org
Cc: "Arne Schwabe \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============2721857150643851795=="
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MISSING_HEADERS,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2721857150643851795==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="kyIGlzhDIX4="; charset=UTF-8

--kyIGlzhDIX4=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Arne Schwabe has upl=
oaded a new patch set (#2)=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2478?usp=3Demail )


Change subject: Do not allow compress migrate to be pu=
shed
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

Do not =
allow compress migrate to be pushed

This can clear the allow-compression s=
etting which is not intended and
can force a client into decompressing comp=
ressed packets when it should
reject them=2E

Reported-By: justwild
GitHub:=
 closes OpenVPN/openvpn#1210
Change-Id: I13a916207869a84b609909497eb7090517=
824226
Signed-off-by: Arne Schwabe <arne@rfc2549=2Eorg>
---
M src/openvpn/o=
ptions=2Ec
1 file changed, 1 insertion(+), 0 deletions(-)


  git pull ssh:=
//gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/78/2478/2

diff --git a=
/src/openvpn/options=2Ec b/src/openvpn/options=2Ec
index 68d8062=2E=2Efb71d=
92 100644
--- a/src/openvpn/options=2Ec
+++ b/src/openvpn/options=2Ec
@@ -6=
773,6 +6773,7 @@
         }
         else if (streq(alg, "migrate"))
      =
   {
+            VERIFY_PERMISSION(OPT_P_GENERAL);
             options->c=
omp=2Ealg =3D COMP_ALG_UNDEF;
             options->comp=2Eflags =3D COMP_F=
_MIGRATE;
         }

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2478?usp=3Demail
To unsubscribe, or for help writing mail filters,=
 visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageT=
ype: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Chang=
e-Id: I13a916207869a84b609909497eb7090517824226
Gerrit-Change-Number: 2478
=
Gerrit-PatchSet: 2
Gerrit-Owner: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
=
Gerrit-CC: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-=
devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schw=
abe <arne-openvpn@rfc2549=2Eorg>

--kyIGlzhDIX4=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Arne Schwabe <strong>uploaded=
 patch set #2</strong> to this change=2E</p><p><a href=3D"https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2478?usp=3Demail">View Change</a></p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">Do not allow compress migrate to be pushed<br><br>This can clear the al=
low-compression setting which is not intended and<br>can force a client int=
o decompressing compressed packets when it should<br>reject them=2E<br><br>=
Reported-By: justwild<br>GitHub: closes OpenVPN/openvpn#1210<br>Change-Id: =
I13a916207869a84b609909497eb7090517824226<br>Signed-off-by: Arne Schwabe &l=
t;arne@rfc2549=2Eorg&gt;<br>---<br>M src/openvpn/options=2Ec<br>1 file chan=
ged, 1 insertion(+), 0 deletions(-)<br><br></pre><pre class=3D"blocks" styl=
e=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pull ssh=
://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/78/2478/2</pre><pre st=
yle=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>diff=
 --git a/src/openvpn/options=2Ec b/src/openvpn/options=2Ec</span><br><span>=
index 68d8062=2E=2Efb71d92 100644</span><br><span>--- a/src/openvpn/options=
=2Ec</span><br><span>+++ b/src/openvpn/options=2Ec</span><br><span>@@ -6773=
,6 +6773,7 @@</span><br><span>         }</span><br><span>         else if (=
streq(alg, &quot;migrate&quot;))</span><br><span>         {</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+            VERIFY_PERMISSION(OPT_P=
_GENERAL);</span><br><span>             options-&gt;comp=2Ealg =3D COMP_ALG=
_UNDEF;</span><br><span>             options-&gt;comp=2Eflags =3D COMP_F_MI=
GRATE;</span><br><span>         }</span><br></pre><p>To view, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2478?usp=3Demail">change 247=
8</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D=
"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><d=
iv itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope i=
temprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itempr=
op=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2478?usp=3Dem=
ail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div s=
tyle=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D=
"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none">=
 Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id=
: I13a916207869a84b609909497eb7090517824226 </div>
<div style=3D"display:no=
ne"> Gerrit-Change-Number: 2478 </div>
<div style=3D"display:none"> Gerrit-=
PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Arne Schwabe =
&lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerr=
it-CC: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourc=
eforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne=
 Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--kyIGlzhDIX4=--


--===============2721857150643851795==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2721857150643851795==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2721857150643851795==--

