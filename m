Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61D02606A32A
	for <openvpn-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:50:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=SAcRhoP9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=OPe9uXhs;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=fBq/wkul;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=FP5q9zaN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lOzJpE935Y/gkJLlT/YD/puaqeCuGuKZ3uiUtcaODxI=; b=SAcRhoP9MIfwdCGpX+UEvUCsT7
	oM+IbdjEmzqLUHnojn9RNnm675BsVuKrFuHKyKWOnv44AlAwDbFJzhMWRj03zEOY4YJBJkEhxOH4p
	0i5mYjgEFpkfn9e3ET3SdyjR6pbGuKRZcOiVUfEBjibXFFwD267v956eTiG3BmYMKUUo=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYR3P-0000000051y-2Rh5;
	Tue, 01 Dec 2026 16:50:07 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYR3O-0000000051m-11zz
 for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 16:50:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=SRYOI2vlPlFnfx+7KorjvWF6BkYcmAz3+ZpniA46UWk=; b=OPe9uXhs16SJs0oS2LEqKMJlgK
 DWMKf5KLSmRHR8awV99Px1pgJIMB++WTEOLopIcQR+E1n3qWOEKZofbzhWp7mnYRRdpMlcBFtgp/K
 TAmjAruurw8v0rcPooQyEfunCdvxN/OwHvwpD5tWZ+jb3xyG4Lqq83EuTTL8j0dbzUYo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=SRYOI2vlPlFnfx+7KorjvWF6BkYcmAz3+ZpniA46UWk=; b=fBq/wkulGXT+nxpqlSlNp0/h1+
 hhVpqZW5ou3B0xvzBvgBNQYd6dqVlYoIXuy/EbZXG+JekKy3C4vvEQNSkU2vq2SEozsCcmDZ6F5j4
 M5y6kYyl28CgHl+hDctECDlVwDKjmJDrkXX3lVQGWf1DJdSTbrMtmq4NzacgnmK4IfWE=;
Received: from mail-wr1-f42.google.com ([209.85.221.42])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYR3M-000000006pj-3Lud for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 16:50:06 +0000
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4a68190a2a7so10140647f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 01 Dec 2026 08:50:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796143798; x=1796748598; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=SRYOI2vlPlFnfx+7KorjvWF6BkYcmAz3+ZpniA46UWk=;
 b=FP5q9zaNiQYkRxj+4poOiff9M+UJf/50M66RWColM6ouENmuVjNX2zohA0bgBtZG83
 mJLGsTalsFOOQ1FnhD/qaxCqAy9OTL3bRcpp/peZVrmBJBHNUnepZPK9TdUfOOVtCGvm
 I0XptQtT2ZPuKWSi7VYxk8niG2TexbO1nhBWtQdxEzRG1N0wqd0Gcm4b/DNkx/GzsomK
 HrrcUZB4K91JFpCi4xdZN5niX89HiI8+zmh96pwBSer9qi9mCQRjdCg2h4TOfnJxViyr
 0S/edo9vp85t7+EzH/9MRziTWqCLhQ8wIhY/VH0zwh/vpBe+4yw1JaYmNqvjGq+sQA2M
 j8Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796143798; x=1796748598;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=SRYOI2vlPlFnfx+7KorjvWF6BkYcmAz3+ZpniA46UWk=;
 b=pWGOuZsTt+RW9atLHZu5da4aOoHX5ynNfq4n93bWzfhU+tOPXspcSEz+z0EH003BBY
 mrMH93PHCwSc4U67+iVppv+hy4aJHIxK2moaiUxa4P/7rA6qc+4jA4bSbH0n1vUg46Kc
 DtQU3ywDgo+fH2veDFBhw0drJFI4s0kQIn7FNBCOsXYqOIA2BP4D3npPrETw5XI/ps3j
 pgjfNqOBHR3QP17gvGw8rFL7oeSc/YLfn5unnoAQuYzQkFDcCp4S+wWfyv6A3n/8mdyh
 u3/ZWD6GP+nvqc1a2eTWLxYwvOPwNeh0QvDpmZORCP8DrwK4vNu9bP6tqCMx8unpd0q5
 PLBA==
X-Gm-Message-State: APuU4Z/osGPohsBcy96b54KJ5eCZVXDKxRbJSB4A65YY7Nekn/TM3v45
 O38+6lrWiT6wezFurABN1hJjjsHvRQMMaIFZWSB9v/QpKihECWInIwt/QtUBylv1qPbzoGwQNpK
 dclIRYqv3HYCxpwerZZZScQn39PbYh74a9WEPDvacYR/UOmQxlrgbTcEhi5kvY+1J4SDP
X-Gm-Gg: AZFdTZcUgf8K+BtWhlsizsGsMyQD1ksD+ew9c4d6p/VkGSMQ+hK95+OeDSn0NECFdX4
 DAwGGJrlbQ1HAUO/Idhcr4mDh5SlKvYx6rokqyXJvrWp7lQdIBHqfcafVQUA8/81rbis2xxvC2G
 bNl1GRZexYaGRLtgbqPYV//Vbmq+mSMibnr4S6tFz6hsT0H7VZUycnStUpQ/kz7l1q+wZgjH0vN
 dkjMBN82ukkunL62AfdYU80xMDS5xuAA4V7yVkSDMIpLfx/WtTe2dAUbfvJLvA5jrM2hVcycH5g
 KIApg+yeOHybxUT7xrrsuysRY9YI2tY3RwFL3UaJ841PnZGN0JEbkRxTPEAtK6cdR8yWtDXX/5m
 GFOk1ptR5tNkV99wTdAZSQe/8+Hvbx8AoGGLMm1owF+zL9zTii4ZhEP5posURJo+ATYbYZDbCLO
 ACn56YZteQlWpNE3D5Y9ynIuFPQt6S2O8gXFjU0kWE1xiaHI2IPlG6fvC3mEldAif4x1BWDhiLf
 VpZYfJaSQB+iPhLvS4CHaLgEjc9yqf0242MMrPkD1Ls8O4Wal8UwjnBWG4P3tlXBP3MQmBs3JRx
 xJgemi2Gp1D85icsESR81epIMlgpz4wQ0ATo5oFvdJlgiYSlSWu4UsoS8zWBnaN0tJe0Iky5kmS
 7lp+sJP2MEwlcJj0oQaAZtawd8jEqt2SLrxQXwuT+WhYPoIFL6RXV0z9Z8w6u0zQaQirHaciK8P
 oogg7RgLgglTUqSw==
X-Received: by 2002:a05:6000:61e:b0:4a4:7328:21f1 with SMTP id
 ffacd0b85a97d-4abb19c020emr65940205f8f.24.1796143798044; 
 Tue, 01 Dec 2026 08:49:58 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab658e2d55sm71310935f8f.5.2026.12.01.08.49.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:49:57 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 1 Dec 2026 16:49:56 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ie5d209e05b6882ef679e5c5d95711c8f416515d6
X-Gerrit-Change-Number: 2379
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2379?usp=email>
X-Gerrit-Commit: c091257ee0a9cbf2c459f031e88c010e314d89cf
In-Reply-To: <gerrit.1796058651000.Ie5d209e05b6882ef679e5c5d95711c8f416515d6@gerrit.openvpn.net>
References: <gerrit.1796058651000.Ie5d209e05b6882ef679e5c5d95711c8f416515d6@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDU4NjUxMDAwLkllNWQyMDllMDViNjg4MmVmNjc5ZTVjNWQ5NTcxMWM4ZjQxNjUxNWQ2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <ce3b46d561d17e1cb5e6ac6abc6990537112861d-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xYR3M-000000006pj-3Lud
Subject: [Openvpn-devel] [S] Change in openvpn[master]: fdmisc: Avoid sign
 conversion warning on Windows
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
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, razvanc@mailbox.org
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============2525040006201242547=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2525040006201242547==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="zgRejKQ6l8w="; charset=UTF-8

--zgRejKQ6l8w=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

H=
ello Arne Schwabe, 

I'd like you to reexamine a change=2E Please visit

  =
  https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2379?usp=3Demail

to look at t=
he new patch set (#2)=2E


Change subject: fdmisc: Avoid sign conversion wa=
rning on Windows
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E

fdmisc: Avoid sign conversion warning on Windows

ioctlsocket takes a =
long but at least MinGW
defines the ioctl numbers as unsigned long,
so a ca=
st is required=2E

Change-Id: Ie5d209e05b6882ef679e5c5d95711c8f416515d6
Sig=
ned-off-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
---
M src/openvpn/f=
dmisc=2Ec
1 file changed, 1 insertion(+), 10 deletions(-)


  git pull ssh:=
//gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/79/2379/2

diff --git a=
/src/openvpn/fdmisc=2Ec b/src/openvpn/fdmisc=2Ec
index e715964=2E=2Ee9d310f=
 100644
--- a/src/openvpn/fdmisc=2Ec
+++ b/src/openvpn/fdmisc=2Ec
@@ -31,18=
 +31,13 @@
 
 #include "memdbg=2Eh"
 
-#if defined(_WIN32) && (defined(__GN=
UC__) || defined(__clang__))
-#pragma GCC diagnostic push
-#pragma GCC diag=
nostic ignored "-Wsign-conversion"
-#endif
-
 /* Set a file descriptor to n=
on-blocking */
 bool
 set_nonblock_action(socket_descriptor_t fd)
 {
 #ifde=
f _WIN32
     u_long arg =3D 1;
-    if (ioctlsocket(fd, FIONBIO, &arg))
+ =
   if (ioctlsocket(fd, (long)FIONBIO, &arg))
     {
         return false;
=
     }
@@ -55,10 +50,6 @@
     return true;
 }
 
-#if defined(_WIN32) && (d=
efined(__GNUC__) || defined(__clang__))
-#pragma GCC diagnostic pop
-#endif=

-
 /* Set a file descriptor to not be passed across execs */
 bool
 set_cl=
oexec_action(socket_descriptor_t fd)

-- 
To view, visit https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2379?usp=3Demail
To unsubscribe, or for help writi=
ng mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail
=

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: mas=
ter
Gerrit-Change-Id: Ie5d209e05b6882ef679e5c5d95711c8f416515d6
Gerrit-Chan=
ge-Number: 2379
Gerrit-PatchSet: 2
Gerrit-Owner: Frank Lichtenheld <frank@l=
ichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg=
>
Gerrit-CC: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvp=
n-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Sc=
hwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Frank Lichtenheld <fra=
nk@lichtenheld=2Ecom>

--zgRejKQ6l8w=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>Frank Lich=
tenheld <strong>uploaded patch set #2</strong> to this change=2E</p><p><a h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2379?usp=3Demail">View Ch=
ange</a></p><pre class=3D"blocks" style=3D"font-family: monospace,monospace=
; white-space: pre-wrap;">fdmisc: Avoid sign conversion warning on Windows<=
br><br>ioctlsocket takes a long but at least MinGW<br>defines the ioctl num=
bers as unsigned long,<br>so a cast is required=2E<br><br>Change-Id: Ie5d20=
9e05b6882ef679e5c5d95711c8f416515d6<br>Signed-off-by: Frank Lichtenheld &lt=
;frank@lichtenheld=2Ecom&gt;<br>---<br>M src/openvpn/fdmisc=2Ec<br>1 file c=
hanged, 1 insertion(+), 10 deletions(-)<br><br></pre><pre class=3D"blocks" =
style=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pull=
 ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/79/2379/2</pre><pr=
e style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>=
diff --git a/src/openvpn/fdmisc=2Ec b/src/openvpn/fdmisc=2Ec</span><br><spa=
n>index e715964=2E=2Ee9d310f 100644</span><br><span>--- a/src/openvpn/fdmis=
c=2Ec</span><br><span>+++ b/src/openvpn/fdmisc=2Ec</span><br><span>@@ -31,1=
8 +31,13 @@</span><br><span> </span><br><span> #include &quot;memdbg=2Eh&qu=
ot;</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
#if defined(_WIN32) &amp;&amp; (defined(__GNUC__) || defined(__clang__))</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic p=
ush</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagno=
stic ignored &quot;-Wsign-conversion&quot;</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-#endif</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-</span><br><span> /* Set a file descriptor to non-blocking */</span><=
br><span> bool</span><br><span> set_nonblock_action(socket_descriptor_t fd)=
</span><br><span> {</span><br><span> #ifdef _WIN32</span><br><span>     u_l=
ong arg =3D 1;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    if =
(ioctlsocket(fd, FIONBIO, &amp;arg))</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    if (ioctlsocket(fd, (long)FIONBIO, &amp;arg))</span><b=
r><span>     {</span><br><span>         return false;</span><br><span>     =
}</span><br><span>@@ -55,10 +50,6 @@</span><br><span>     return true;</spa=
n><br><span> }</span><br><span> </span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-#if defined(_WIN32) &amp;&amp; (defined(__GNUC__) || defined(__c=
lang__))</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC d=
iagnostic pop</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> /* Se=
t a file descriptor to not be passed across execs */</span><br><span> bool<=
/span><br><span> set_cloexec_action(socket_descriptor_t fd)</span><br></pre=
><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/23=
79?usp=3Demail">change 2379</a>=2E To unsubscribe, or for help writing mail=
 filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dem=
ail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/Emai=
lMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eor=
g/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2379?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Cha=
nge"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newpat=
chset </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<d=
iv style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Id: Ie5d209e05b6882ef679e5c5d95711c8f416515d6 </div=
>
<div style=3D"display:none"> Gerrit-Change-Number: 2379 </div>
<div style=
=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> G=
errit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div =
style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2=
549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: R=C4=83zvan Co=
jocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Ge=
rrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </di=
v>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-ope=
nvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention=
: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>

</body></html>
--zgRejKQ6l8w=--


--===============2525040006201242547==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2525040006201242547==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2525040006201242547==--

