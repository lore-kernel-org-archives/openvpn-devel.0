Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55219606A31D
	for <openvpn-devel@archiver.kernel.org>; Thu, 10 Dec 2026 11:03:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=XC5MHLsg;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=jlnaE2Ir;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=IfT0Vcir;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Mffufm11
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0/0meoWP2yfm4Ok3uatiuJ/AFYDtSZSFGa4oxLqr3WM=; b=XC5MHLsgFrJo4Tt8wpRsaRvptV
	dXxnANiN9XPMA1/4D6sfdaanoDicwqRRaJLFuoQ+5CUxR3G6HXNhyNz6wS4iyyoLLm0/kldMkHV7Q
	AyCzKHUo6GSV8YQW91KTTh7u8IALR/ON/auQzrAydoUMs4o0QOmp0JxEWJrJLS01lMWw=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbbw7-000000005oz-18AI;
	Thu, 10 Dec 2026 11:03:43 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbbw6-000000005ot-3avF
 for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 11:03:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=SKPh5MjgIvl4AGlF5zc2aLAaD0AHMdzGT6uF6rG9IWM=; b=jlnaE2IrTG0akFMA0TFDlUDVE1
 iX3+FowJVqfVrwzxOzLE2uTVw5Px+X6R8fBAQNPfXYx26nhXSaHqJxH26D7cMARK9DVhPRpzLJgER
 f/91xJrkdUXsujZVPzEdmmD7wi6YWnEMfVtEtGBr/k6oIWDRa3FB+R5Nih+0vwge1xOY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=SKPh5MjgIvl4AGlF5zc2aLAaD0AHMdzGT6uF6rG9IWM=; b=IfT0VcirZ/KWU4p2kmsS0bPRyb
 xezFuJzMvsq4NjObB/sBo/B59CHc5Rif4uTznvr837n59PgmmX5v2fTpTi8eGnK8+IeaSDoS2yRvY
 mMG9KJVQR2UT3iQfeIXub1xmDpJ6bR15snIrNLZr0XJunzDpYwNTIkSaXBVOfkRJnYmc=;
Received: from mail-wr1-f50.google.com ([209.85.221.50])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbbw2-0000000040g-46NB for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 11:03:42 +0000
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-498f5fa5103so1125395f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 10 Dec 2026 03:03:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796900612; x=1797505412; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=SKPh5MjgIvl4AGlF5zc2aLAaD0AHMdzGT6uF6rG9IWM=;
 b=Mffufm11u2V82PqUpqrfYWLQsuNjLc90fzkubOeoBXVdbWf1+8+AlYvmN6gZpX/7rd
 oCeeMV1L8H/n/rA2unkZBSZkekpvo2trGNw92hJYBvq0cxHfCNwh+w5MBisjb8oNvzwY
 l2+8AfXHxqCCarV22Bgg0s0OGDjfhqN/Shz5AjKTlZSv+VYKAkcKaegH00yk89787Y7o
 lQNYCanvbW44owQhf0p13WPnH4B7tScQnZ6F5FJK5bgWJDQPpprLo4tESmFYqNNEtLqL
 0tt5A9iE6Lf2hCmKejG+xlDbLwqF0HMNgXVoTKzrT/k4lpmipLNks0xnEsDijfRsW/Xu
 ohrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796900612; x=1797505412;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=SKPh5MjgIvl4AGlF5zc2aLAaD0AHMdzGT6uF6rG9IWM=;
 b=aLdhqFTU20DAb2MNtPs+IhByh8fI2stZnmp4bvMX1UZZiXCJX9w55ibnEZEF0PzDw1
 VYnS743bDsll16fRvg9inJcjcFcZ+BVMoEFlWXIXCL4L6R31tdbgRRIsJv89kIFgIz2E
 U6zSBVNjzGLSa7Rj1jSJ6evChgMaMjyf4Z9O1WYL2A0XaAvUIxZ0aP/dlXYF9Hbz1wer
 oT8bAgr7xHTffdqoJR3p6WMUfQx7qQ5qVB52UHA8/4uE5Zis8Mw7KdEwBrGwODcnEKM9
 9kfzUpTru9k7HFrHQS+cGfyer6IrwFMA8D7fQJISHXMlm+YMqL2jWPPXPlgM4a5B7MCY
 ex7A==
X-Forwarded-Encrypted: i=1;
 AL+hErGTpY/uo6EzY37o9h0Lw9K8gPA2iyUnXaC79p+aGlIoWC/gnBeRAK8ry0vDAbx4eRCelXHRtat+zeBddkgB@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8N9vLrGULticoXGwnFO3aFJkhPsSHaVeztVH95TcDexvwe/clr
 lA1Dp0YAQ2g+8lEmy+tD6jRWtDrCqikMhbQXqX+qajXDAslrUOIFnVmbKLvwVpB75AEZ3MUXqOo
 Sx9Lzaf+Ps0FQUvuly6h5p3so6OcCeoMy6UgyfeCtgzfRAQ3Xt7IqgvfI9j+Kj9oDm3Ft
X-Gm-Gg: AZFdTZdogiMKdBxcxJbrwZ/56CmRT0QcuKzcGVSSVf+Hq0iMDp0xqlybGFn2JRZtZ9f
 1nDe+dVvRvsDe7URmm4CqaindF4F04P3z6BgAC38yV/AdVh5ciU8F3RM1E/bIVmME8xh7tJZ/rl
 M0dFIytTLcaFjJPVJR8xQ89FuJkKmPeM48K8zHpZjbWePlWrhTmpTLuHV4NfGh0EaV7HvKIhZEr
 4hmRhgiJ8cHz1foEzHavegHDS8A2tLO3JRBBLOYfKV74awDYf+GZw83OhDepGUiPTUrZHWrhUq6
 xoSYz5PMQBhsIt7ByIaH9B4bfM3QoIzuUbuw0KDI/HFETC0li8kZ4S46Ap9DsfewmfxdFOycX2H
 EJKRQzH0qmCRlWU/gmXmPA03Hjk3CeRkUx3Vzum8rQ3vhimgnhcYu5JRTH2AAl9WcLzSQ9m69dG
 qUuraZG2cOY67HhFymdaPTvH/jSUxxS4T6t7YW2lzh05LaFijmZhy70xCMyLr9PTWmFrUAmm2s1
 kl48X9X7cfpywMpRAKs7x0vGmaufMIR3+n816tt/oRSSSiqNs8hiyCu2ptQ/aMJWoFKn6qjWowm
 P8CFLFQXV8bvG1AyXQhBLU1XufQCrR7rmwsF05mUEWFPEcWiyNa8J5a9EFuGh0g49wTXq3vU72t
 ad9DTMhj0YLP3l9brcToLoZ+19gcPu9OIxNAhgVNqk7AgGx4gmQituPEwGZJ5pLkiMGHnmoYYl3
 FlzAHlDUFy2LQcKHo=
X-Received: by 2002:a05:600c:870c:b0:4ba:7e6:53d6 with SMTP id
 5b1f17b1804b1-4bc0ed3e11cmr102031145e9.33.1796900612117; 
 Thu, 10 Dec 2026 03:03:32 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1b4d6e31sm47337915e9.14.2026.12.10.03.03.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 03:03:31 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 10 Dec 2026 11:03:30 +0000
To: Max Fillinger <max@max-fillinger.net>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d
X-Gerrit-Change-Number: 2416
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2416?usp=email>
X-Gerrit-Commit: 1ad4ac106c22b450f798b9accf7909ed84b243ac
X-Gerrit-Comment-Date: Thu, 10 Dec 2026 11:03:30 +0000
In-Reply-To: <gerrit.1796856616000.Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d@gerrit.openvpn.net>
References: <gerrit.1796856616000.Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2ODU2NjE2MDAwLklhNzgwYjJlMWQzM2Q3MmZlMmZmMzhiY2E2NTYxMTk4ZDI5YzhmNTNkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <2254b992b0722298d597f91cb6acd02b14e68960-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbbw2-0000000040g-46NB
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
From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= via Openvpn-devel
 <openvpn-devel@lists.sourceforge.net>
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, max@max-fillinger.net
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============8887454380594709298=="
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8887454380594709298==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="FJtBTGlbO1Q="; charset=UTF-8

--FJtBTGlbO1Q=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Max Fillinger=2E

R=C4=
=83zvan Cojocaru has posted comments on this change by Max Fillinger=2E ( h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demail )

Change subjec=
t: Check sscanf return values for remote-cert-ku
=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1:

(1 comment)

File src/=
openvpn/options=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416/comme=
nt/0d5b5b9d_eff91157?usp=3Demail :
PS1, Line 7401:             int ret =3D =
sscanf(p[j], "%x", &(options->remote_cert_ku[j - 1]));
> Not just the input=
 size undefined behavior, something like `a0,88` parses as `a0`, with no er=
ror=2E [=E2=80=A6]
Forgot this before, but mbedTLS represents decipherOnly =
as `MBEDTLS_X509_KU_DECIPHER_ONLY` (0x8000, bit=C2=A08) which passed before=
=2E With the mask instead of `< 255` that would also now work=2E



-- 
To =
view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demail
To =
unsubscribe, or for help writing mail filters, visit https://gerrit=2Eopenv=
pn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: =
openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ia780b2e1d33d72fe2ff38bca65=
61198d29c8f53d
Gerrit-Change-Number: 2416
Gerrit-PatchSet: 1
Gerrit-Owner: =
Max Fillinger <max@max-fillinger=2Enet>
Gerrit-Reviewer: Arne Schwabe <arne=
-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mail=
box=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Ene=
t>
Gerrit-Attention: Max Fillinger <max@max-fillinger=2Enet>
Gerrit-Attenti=
on: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Thu, 10 =
Dec 2026 11:03:30 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
Comme=
nt-In-Reply-To: Max Fillinger <max@max-fillinger=2Enet>
Comment-In-Reply-To=
: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>

--FJtBTGlbO1Q=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Max Fillinger=2E </p>
<p>R=C4=83zvan Co=
jocaru has posted comments on this change by Max Fillinger=2E</p><p><a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demail">View Chang=
e</a></p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li s=
tyle=3D"margin: 0; padding: 0;"><p>File src/openvpn/options=2Ec:</p><ul sty=
le=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0=
 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/2416/comment/0d5b5b9d_eff91157?usp=3Demail">Patch Set #=
1, Line 7401:</a> <code style=3D"font-family:monospace,monospace">         =
   int ret =3D sscanf(p[j], &quot;%x&quot;, &amp;(options-&gt;remote_cert_k=
u[j - 1]));</code></p><p><blockquote style=3D"border-left: 1px solid #aaa; =
margin: 10px 0; padding: 0 10px;">Not just the input size undefined behavio=
r, something like `a0,88` parses as `a0`, with no error=2E [=E2=80=A6]</blo=
ckquote></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: =
break-word;">Forgot this before, but mbedTLS represents decipherOnly as `MB=
EDTLS_X509_KU_DECIPHER_ONLY` (0x8000, bit=C2=A08) which passed before=2E Wi=
th the mask instead of `&lt; 255` that would also now work=2E</p></li></ul>=
</li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2416?usp=3Demail">change 2416</a>=2E To unsubscribe, or for help wri=
ting mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings=
?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=
=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://=
schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2416?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn <=
/div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: Ia780b2e1d33d72fe2ff38bca6561198d29c8f=
53d </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2416 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display=
:none"> Gerrit-Owner: Max Fillinger &lt;max@max-fillinger=2Enet&gt; </div>
=
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn=
@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=
=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Max Fillin=
ger &lt;max@max-fillinger=2Enet&gt; </div>
<div style=3D"display:none"> Ger=
rit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div =
style=3D"display:none"> Gerrit-Comment-Date: Thu, 10 Dec 2026 11:03:30 +000=
0 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div s=
tyle=3D"display:none"> Gerrit-Has-Labels: No </div>
<div style=3D"display:n=
one"> Comment-In-Reply-To: Max Fillinger &lt;max@max-fillinger=2Enet&gt; </=
div>
<div style=3D"display:none"> Comment-In-Reply-To: R=C4=83zvan Cojocaru=
 &lt;razvanc@mailbox=2Eorg&gt; </div>

</body></html>
--FJtBTGlbO1Q=--


--===============8887454380594709298==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8887454380594709298==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8887454380594709298==--

