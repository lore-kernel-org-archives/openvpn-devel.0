Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E32B606A31A
	for <openvpn-devel@archiver.kernel.org>; Thu, 10 Dec 2026 19:32:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=LgFr9tdh;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=QJiBT75O;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=HE07EJKb;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=D2fPJ8mm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Mq3KT07/RyOzj4AnbgAondtmDv1fPYiOoxcoSyevKlY=; b=LgFr9tdhqT0j2vd9iSoldkZqc6
	jLR1VArHOwXpoiAATERhxHkDB0ubafghOv6mQAKFpXCnkmJv3svlP7M0YJxc3Xr/t1m1GTL65UgGW
	MS7fRjuiKB0dLxZ94blo0w7i56nInmSN3I+nXc33hd3ZYxlttPgjcGEItTwAybj8gAkw=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbjs8-000000004tN-3ppQ;
	Thu, 10 Dec 2026 19:32:08 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbjrx-000000004t0-3dXL
 for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 19:31:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=kZia0I3W5tbromfozz4HVz6CwH9VIFjZB4hoFSsMIOQ=; b=QJiBT75OluS7h33wCY/cwDDS6O
 Iehp8Ikld79Rcb/s9uwxcVEueyIY3H4/Gxgon/7d+T0u/GpXsfFcHYflaIZsw7g5oVgIZ8iLisY77
 5pGUESuI6oOtUshPD++vXAja0bla/ZJjI96WU+KosHon7Xf5i7AVqR0Gqytg8CdcHKsU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=kZia0I3W5tbromfozz4HVz6CwH9VIFjZB4hoFSsMIOQ=; b=HE07EJKbR3SK+HoDmFG3Z9l31+
 LCRkbho/kGW88qOvg15+m2BzmPbWb+6H/Uk82N/H3/xNnxvFxfBzzFhSfF+UmcOFcMZHCt0phTojz
 8RZ4Uid95N+kZF0RMzsoTaOb2+xngr2pH2hEtFnqWXpUgmCAlDImN0zF9eTCfVdE6sbg=;
Received: from mail-wm1-f41.google.com ([209.85.128.41])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbjrv-000000002tu-2yaA for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 19:31:57 +0000
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bc254f61cdso1504535e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 10 Dec 2026 11:31:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796931109; x=1797535909; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=kZia0I3W5tbromfozz4HVz6CwH9VIFjZB4hoFSsMIOQ=;
 b=D2fPJ8mmVdtnUMSTxhPX678StvmTdYmx/SsQLLF9OXrgmawjd4h5gOCBDxNSeF6V89
 32UB5K3xWR5p3AiwBLa0Kp54OraH6RsEfK0Raax2V/29Y0Gnde35LHkw5fjlpQsX4rn1
 NQwCFNlyi7q0PPau9VdxrcZUuw4E0q/V+pdkw4cm38A4w7NJ27RUR7wFRl5HfyPS6bnL
 zlXdFZpnhSlqF8r0Rl7Lr8iC88vE8v7zQZQu+TnpPOe1AN5VKpCjAR1s31eES4juV35O
 tOvZnUugccJlLUDV9O2QCFWrR+rrO2EXtYsXGqElYLRhl5kLit1xsCo5zEp0QBiMfyWf
 tXUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796931109; x=1797535909;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=kZia0I3W5tbromfozz4HVz6CwH9VIFjZB4hoFSsMIOQ=;
 b=BKPVqUPYTPpYCzsUIMdcLdbick5VLj5LgTMArqzs9kdKW4U3iafgEFAuQqWVPIVz7M
 EvCibdcc0ru3r/P/n3i7SxaPf5rdEECX+XBx04ZIBY/Oz4XSCzvGAYsZ2674bsx8ZDcS
 iAOh1JfY+Wz3rRX28zHIRJXQCi0Jvt/jQjnmd26dCAGKUgATJ55V4A0A65wNtwm3mhQx
 ZZ1LA5lhepTzLr/ISmPrjJZwHZy0yTSLSt9fkyIoq7OlVOkJX6o0lHUvPFu9DUCNE4qk
 yX0XOdSWxXlXqUvti2Sbx5isaI4l1sMbNc8SDWp0BnMttq6xkIqZ6yiyUznYSIfyx8aG
 bG0Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFoXow+u+V9QFP1MxmY3LwVKe80TDcQE9M0i8jYZJ/hmFJ8ezR4szNRuwfOUTq9ydrPXgTew9LUxn9uDyJj@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+dP1PwDn0gPA5+tySM80qPpuz4dlALzplVi0GkemkdWCORq110
 d65VnLjD3xvtZxd0P0vcZGlLwb+MRz6aaAMiZqVMsc5ItxQ7rGMufQIRCtIbFrQYfeWefcb3rtm
 RjvzENDwx6oaeg/BZeCQSuyA7m2RM1ZiPMYJltQIPqFnFAObzgZRAai+3hoDvGJhzME/M
X-Gm-Gg: AZFdTZdjx8ld5bidC36a3XUKJkt9hldMgrZpwtYhJNP21SngaOcbuSbQ9NBxH7Gs7e3
 NoZQZPLP02V8OUKYB5peJBW5Zuuc1l8qcNE+6H+bVnLuyhqd+j84cNrwPou5hbJfFyWR4kCYrAE
 jFXzojhlwXkzLQOi9/K8WL8QRpsjRh0ES3TdOMc1DVhrap7eK1HYvoSzssof/vLOONx4rMr8bEh
 fiGqZue44VrCzZen0TemEYn//lTix/2Uh9qIx42r8OaaT91S1XLdsRaoyj0aW3PUnVt6goBzQx2
 cs9r1ZjtF9O67ipHflJkbAuFO5JUfSLITOSzyASEtuYu9SWfELt/eScQ6Isikb4BJxL2aIrIdlA
 M8iirVCh07Z7bwaDWbsvSCuD8IMaKhkDV7920/uMQOoWmUtH86Ve3Wa1oqTvJlTueXCxOGW+JB6
 LH5nw5aQJuq5TSMtMWgVir4IbNI49uQy/DgLIJNU0Z1qhraa2+AvtMSCuYFDq4ssWtUFQfne+Zb
 8NQgRh4eK1odj+zBJYJt7n90r3z1XTAaJkKB99eLgeqTEU7TTYFtoOFR1jd0uQc0LmBNyY6wzxm
 +CgwnR8XsFuJX0O6o22C8C5YbllI8woHPhfPoFfqLPaNiYn6rWtFcMOAHMrQirP5/z6VP2TMlqi
 OZXjUyWpeSf7dqZvD4iRjrjB1U6Dg6au3IOYny8vh8W6ilUx9Vj8G06SasaWAqXMaXmFW05Rekc
 ajGVjvscJalsb1uJM=
X-Received: by 2002:a05:600c:1d06:b0:4bb:5f95:c014 with SMTP id
 5b1f17b1804b1-4bc27b66887mr6340235e9.19.1796931108909; 
 Thu, 10 Dec 2026 11:31:48 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc288071e4sm720765e9.1.2026.12.10.11.31.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 11:31:48 -0800 (PST)
X-Google-Original-From: "Max Fillinger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 10 Dec 2026 19:31:46 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d
X-Gerrit-Change-Number: 2416
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2416?usp=email>
X-Gerrit-Commit: 1ad4ac106c22b450f798b9accf7909ed84b243ac
X-Gerrit-Comment-Date: Thu, 10 Dec 2026 19:31:46 +0000
In-Reply-To: <gerrit.1796856616000.Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d@gerrit.openvpn.net>
References: <gerrit.1796856616000.Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2ODU2NjE2MDAwLklhNzgwYjJlMWQzM2Q3MmZlMmZmMzhiY2E2NTYxMTk4ZDI5YzhmNTNkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <59b1dbf93b930a68cfefc4058e5dec3e8dde3fb6-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xbjrv-000000002tu-2yaA
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: Check sscanf return
 values for remote-cert-ku
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Max Fillinger \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: max@max-fillinger.net, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Max Fillinger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============0888642926513610579=="
X-Spam-Status: No, score=-1.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0888642926513610579==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="NiMbDeUAh+U="; charset=UTF-8

--NiMbDeUAh+U=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Max Fillinger has posted comments on this change by Max Fillinger=2E ( ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demail )

Change subject=
: Check sscanf return values for remote-cert-ku
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1:

(1 comment)

File src/ope=
nvpn/options=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416/comment/=
c0fccec0_3865bdd9?usp=3Demail :
PS1, Line 7401:             int ret =3D ssc=
anf(p[j], "%x", &(options->remote_cert_ku[j - 1]));
> Forgot this before, b=
ut mbedTLS represents decipherOnly as `MBEDTLS_X509_KU_DECIPHER_ONLY` (0x80=
00,  [=E2=80=A6]
I'm completely confused now=2E How is 0x8000 bit 8? Becaus=
e of little-endian? That would have to be really confusing to type=2E Is Op=
enSSL the same?



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/2416?usp=3Demail
To unsubscribe, or for help writing mail filters, vi=
sit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType=
: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I=
a780b2e1d33d72fe2ff38bca6561198d29c8f53d
Gerrit-Change-Number: 2416
Gerrit-=
PatchSet: 1
Gerrit-Owner: Max Fillinger <max@max-fillinger=2Enet>
Gerrit-Re=
viewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Li=
chtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <=
razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esour=
ceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eor=
g>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comme=
nt-Date: Thu, 10 Dec 2026 19:31:46 +0000
Gerrit-HasComments: Yes
Gerrit-Has=
-Labels: No
Comment-In-Reply-To: Max Fillinger <max@max-fillinger=2Enet>
Co=
mment-In-Reply-To: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>

--NiMbDeUAh+U=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Max Fil=
linger has posted comments on this change by Max Fillinger=2E</p><p><a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demail">View Chang=
e</a></p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li s=
tyle=3D"margin: 0; padding: 0;"><p>File src/openvpn/options=2Ec:</p><ul sty=
le=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0=
 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/2416/comment/c0fccec0_3865bdd9?usp=3Demail">Patch Set #=
1, Line 7401:</a> <code style=3D"font-family:monospace,monospace">         =
   int ret =3D sscanf(p[j], &quot;%x&quot;, &amp;(options-&gt;remote_cert_k=
u[j - 1]));</code></p><p><blockquote style=3D"border-left: 1px solid #aaa; =
margin: 10px 0; padding: 0 10px;">Forgot this before, but mbedTLS represent=
s decipherOnly as `MBEDTLS_X509_KU_DECIPHER_ONLY` (0x8000,  [=E2=80=A6]</bl=
ockquote></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap:=
 break-word;">I&#39;m completely confused now=2E How is 0x8000 bit 8? Becau=
se of little-endian? That would have to be really confusing to type=2E Is O=
penSSL the same?</p></li></ul></li></ul><p>To view, visit <a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demail">change 2416</a>=2E T=
o unsubscribe, or for help writing mail filters, visit <a href=3D"https://g=
errit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemsco=
pe itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D=
"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url"=
 href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demail"/><met=
a itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"di=
splay:none"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"=
> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch=
: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ia780b2e1d33=
d72fe2ff38bca6561198d29c8f53d </div>
<div style=3D"display:none"> Gerrit-Ch=
ange-Number: 2416 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </=
div>
<div style=3D"display:none"> Gerrit-Owner: Max Fillinger &lt;max@max-f=
illinger=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arn=
e Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </=
div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt=
;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: o=
penvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razvanc@ma=
ilbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne =
Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:non=
e"> Gerrit-Comment-Date: Thu, 10 Dec 2026 19:31:46 +0000 </div>
<div style=
=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:non=
e"> Gerrit-Has-Labels: No </div>
<div style=3D"display:none"> Comment-In-Re=
ply-To: Max Fillinger &lt;max@max-fillinger=2Enet&gt; </div>
<div style=3D"=
display:none"> Comment-In-Reply-To: R=C4=83zvan Cojocaru &lt;razvanc@mailbo=
x=2Eorg&gt; </div>

</body></html>
--NiMbDeUAh+U=--


--===============0888642926513610579==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0888642926513610579==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0888642926513610579==--

