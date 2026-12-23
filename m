Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCA93606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:14:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=jWx3QwME;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=lw/bm38N;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=MUcGFEKX;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Oh1rO/3f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+NHiPxVNnuQeO/EbBJ+Svk5S7ebCvdFhSoijP3OFS+4=; b=jWx3QwMElBUS8rngyY83WnngKr
	ynjDWwFnyMV7mZo4Gqr4n7QdLzGdpMXcYXc/aLT+R34wGrE4ESkWq8Zqd1IYGALWRomrbmzeOU270
	JAb0ZtKdaI8U9tMUwpuGZF/qS/2Vvc0HYDMm2zJMSV3sVq+pjpOOVrZnw0tUbHx3VvI4=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgLEa-00000000769-3b83;
	Wed, 23 Dec 2026 12:14:20 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgLEZ-0000000075x-2Zqh
 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 12:14:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=sGNue5UIzQUD41QNjqY82M109ZYcriEEXxHZPLYXk2Y=; b=lw/bm38NJGHxZtRJcfWlXSSBuj
 Ar28+DtFeDOmfGJ9EPmykJmoZFTg4StyCodaHXpSF/JMXN/2DRfAxHidiNV7yUNDP96I10I3UdmLI
 F4MJ0S0Lt/qWZCLa8xEfRJlrP/b718Y4jTmdEs5WyG+GBbC9nLr5Mu2JHCnc9g3j0w18=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=sGNue5UIzQUD41QNjqY82M109ZYcriEEXxHZPLYXk2Y=; b=MUcGFEKXOH88elAwWBy6fiRaCx
 8DaEdo3/E5Z4v/dp9VmBnEg9VEP5KzdAfQlkYxjBzFc0qHxWwvVJSXkLiz8yERbEVXnheNOudD1XN
 ic74+RGtAiaVeO0kgcOJqhIqEG6dQUUzJyoJVZHzv79E8Q8k45i80msUka20tD/YkvM0=;
Received: from mail-wr1-f44.google.com ([209.85.221.44])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgLEX-000000002xl-2MhK for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 12:14:19 +0000
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4eff2ca98bdso1096413f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 23 Dec 2026 04:14:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798028051; x=1798632851; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=sGNue5UIzQUD41QNjqY82M109ZYcriEEXxHZPLYXk2Y=;
 b=Oh1rO/3f0nh+aBVa/nt0xnH20Z52OgM22CzV/fXl7ZF6iQUs901D8gay8wZ/Zw0KG1
 E5GGwDPk2FmZlRKsAy4kY2HerJ7C/GIumwJD3ybXBtvBpTbnrE6RexGf2lo5kotjcFNe
 qeo0AWmfchiNjFv/+IlEXDW9S6t/kzAgxRs3jRNfrR0MaxiKOZYv3tiIFK8xWG0azRAS
 rhuLpJtP5rTILmDUc1OardzlJF3V4Qq4BVBQeOGU/mjgcAR/AIlmsUIz6u+mBjvIcvCN
 KaqSlOps/Civ9yMKS4j4qn/gilviCoCh6PjfJawRaxr+4xMO20VFm1fATj7koIi7vzD4
 Pmsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798028051; x=1798632851;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=sGNue5UIzQUD41QNjqY82M109ZYcriEEXxHZPLYXk2Y=;
 b=VpCxFxAEnor+FvF6keJsoPSpqApOylnFFDoFwJ5JxPjKZw74Di+cMwSe/KPbf+SGgv
 UUbPysrEVQOn1cKVVimS/lJfPL31iVDEXncQ92cajnnTV+rAMc8KZpqYUESei36NTAa1
 OLjVPiNx72yZyUxuAKrezkcqUF5KUCZWDc6xZHJllJJhozDfyoBGPM62FQVTXJESGnNj
 rCCkuuLB//MV78WMTPA0c24VPeciWZjQo/yLX6K/ozj3AFlWof+MwHgX6sQKQm5vuTit
 TtGu321MlQ4mNcPU6vibwiZ5AoyVIwkNafuzQ1uYedmDTwTJYB0F14yhkHD8lW221Q+d
 synA==
X-Gm-Message-State: AB4q+uG3+z7ge7IE5UgFMDuNnRh+wPDHNxtWAaBB88YWrO8xM9cgOFjI
 J1ZVKhvnEUH1U+6NlQP5dUgIZUGZzAe1pgH3vd9hHp+IANi8/tmpve78yuJTUf2NxabpQcZvJ9d
 OBEW8IPlGVXkrCxvagY12cBOkqhJIDS9ykPV8h5XDXiAeAp3TxtsZnYg0gYcLFWouqn2o
X-Gm-Gg: AZFdTZdvAW2JnRybcHr2yNG9DiKDWiniDlkpJKJhDKQJ3H9XzNGq8CGWTA4trVp9sPC
 jgw4CofjC/VbpxlOyzzQ2cA7q65qXhGDWPxsHzp22ETCBb57DQ7AY98R2xJRw2QFGJqH4/dLuAc
 sPiWyQQt3Kd0TL/IQzDDLMUx7avcp7TRxLXDLl3dFKduNStLYiFbPJpDoyWHCssCHA0u2ebBwCR
 gQa43YjgK8/fGVRma4rwlTexHapbKr6EnOcz/7RpBzTm3Pl9qurvZcWNZqZRnD8QN00iCHqxOcr
 UETchPDBQzIhP/LwxJkKYxBOqPKUtItKlnt98DIwhPE0F7FdvOrRfhVivnDLopzRB8CQVDwdsaq
 Pkhih2B1q/OW0tJmk3NBnf4fhOo1f+niYykHLV+fNcOSZM6E/SZb45hrn8VxJhNnaKelDCMnNK4
 ngi+OjgJJ551XganowoNC9f83PuEyZ5iAtU3dTUPzIE+aboOYOf6qg4+qIKVZJff51QTiPC8+wt
 fQRqXdAWMT/0REmEAw0J84gtaQNvOHtUq5UpDVqJQZ4FlnMLlKaaorIpJk0IAc3S5rEZAqC+YWo
 SWpCMwVz6zo5djx17Giq1mQTfcxTwE/WxRngM8UKmoFIoIvfjdl2Wm5OU/rwsnto0lo8Jetpc1v
 uxLASdsIxDdSrr8lcqkiM5NzsTDHp+/aSUiAjG9pNHTVBi5nDMEARiB6q9lKQVOqIw926IC8CXo
 K0kfv0/9MvC7gC4wenPgKiBK+7wOS5cQ+qXhmqKg==
X-Received: by 2002:a05:6000:43d7:b0:4ef:82e:c82a with SMTP id
 ffacd0b85a97d-4f00ba95d90mr8236242f8f.15.1798028050802; 
 Wed, 23 Dec 2026 04:14:10 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4effb00e476sm10959491f8f.41.2026.12.23.04.14.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 04:14:10 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 23 Dec 2026 12:14:09 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Id23036489d6b5aabfe0654f818902e9786ebbb8d
X-Gerrit-Change-Number: 2460
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2460?usp=email>
X-Gerrit-Commit: 2e4b7e003e41300be9df8738dcbd6965dc084d0d
In-Reply-To: <gerrit.1797874601000.Id23036489d6b5aabfe0654f818902e9786ebbb8d@gerrit.openvpn.net>
References: <gerrit.1797874601000.Id23036489d6b5aabfe0654f818902e9786ebbb8d@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3ODc0NjAxMDAwLklkMjMwMzY0ODlkNmI1YWFiZmUwNjU0ZjgxODkwMmU5Nzg2ZWJiYjhkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <2bdce8c2de53b27631126ee6ac58409d279c7b1e-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgLEX-000000002xl-2MhK
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Windows: make
 overlapped_io->status a DWORD
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============6457359634581796178=="
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6457359634581796178==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="9hpiTDfwkyE="; charset=UTF-8

--9hpiTDfwkyE=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#3) to the change originally cre=
ated by Frank Lichtenheld=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
460?usp=3Demail )

The following approvals got outdated and were removed:
C=
ode-Review+2 by R=C4=83zvan Cojocaru


Change subject: Windows: make overla=
pped_io->status a DWORD
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E

Windows: make overlapped_io->status a DWORD

We fill it with Get=
LastError() mostly, so
this fits=2E

While looking at the code, fix some ot=
her
sign conversion warnings related to
overlapped_io=2E

Change-Id: Id2303=
6489d6b5aabfe0654f818902e9786ebbb8d
Signed-off-by: Frank Lichtenheld <frank=
@lichtenheld=2Ecom>
Acked-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Gerri=
t URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2460
Message-Id: <2026122=
2220626=2E26222-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Email-archive=
=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42884=2Ehtml
Signed-off-b=
y: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/tun=2Ec
M src/o=
penvpn/win32=2Eh
2 files changed, 7 insertions(+), 7 deletions(-)


  git p=
ull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/60/2460/3

diff=
 --git a/src/openvpn/tun=2Ec b/src/openvpn/tun=2Ec
index 904f3b5=2E=2Ed193a=
2a 100644
--- a/src/openvpn/tun=2Ec
+++ b/src/openvpn/tun=2Ec
@@ -3387,13 +=
3387,13 @@
         tt->reads=2Ebuf =3D tt->reads=2Ebuf_init;
 
         in=
t len =3D maxsize ? maxsize : BLEN(&tt->reads=2Ebuf);
-        ASSERT(len <=
=3D BLEN(&tt->reads=2Ebuf));
+        ASSERT(len > 0 && len <=3D BLEN(&tt->=
reads=2Ebuf));
 
         /* the overlapped read will signal this event on =
I/O completion */
         ASSERT(ResetEvent(tt->reads=2Eoverlapped=2EhEven=
t));
 
         status =3D
-            ReadFile(tt->hand, BPTR(&tt->reads=
=2Ebuf), len, &tt->reads=2Esize, &tt->reads=2Eoverlapped);
+            Rea=
dFile(tt->hand, BPTR(&tt->reads=2Ebuf), (DWORD)len, &tt->reads=2Esize, &tt-=
>reads=2Eoverlapped);
 
         if (status) /* operation completed immedia=
tely? */
         {
@@ -3408,7 +3408,7 @@
         }
         else
        =
 {
-            const int err =3D GetLastError();
+            const DWORD =
err =3D GetLastError();
             if (err =3D=3D ERROR_IO_PENDING) /* op=
eration queued? */
             {
                 tt->reads=2Eiostate =3D =
IOSTATE_QUEUED;
@@ -3445,7 +3445,7 @@
         /* the overlapped write will=
 signal this event on I/O completion */
         ASSERT(ResetEvent(tt->writ=
es=2Eoverlapped=2EhEvent));
 
-        status =3D WriteFile(tt->hand, BPTR(=
&tt->writes=2Ebuf), BLEN(&tt->writes=2Ebuf), &tt->writes=2Esize,
+        s=
tatus =3D WriteFile(tt->hand, BPTR(&tt->writes=2Ebuf), (DWORD)BLEN(&tt->wri=
tes=2Ebuf), &tt->writes=2Esize,
                            &tt->writes=2Eo=
verlapped);
 
         if (status) /* operation completed immediately? */
@=
@ -3462,7 +3462,7 @@
         }
         else
         {
-            const=
 int err =3D GetLastError();
+            const DWORD err =3D GetLastError(=
);
             if (err =3D=3D ERROR_IO_PENDING) /* operation queued? */
  =
           {
                 tt->writes=2Eiostate =3D IOSTATE_QUEUED;
@@ -=
3487,7 +3487,7 @@
 int
 tun_write_win32(struct tuntap *tt, const struct buf=
fer *buf)
 {
-    int err =3D 0;
+    DWORD err =3D 0;
     int status =3D =
0;
     if (overlapped_io_active(&tt->writes))
     {
diff --git a/src/open=
vpn/win32=2Eh b/src/openvpn/win32=2Eh
index 4a15fb1=2E=2E4609627 100644
---=
 a/src/openvpn/win32=2Eh
+++ b/src/openvpn/win32=2Eh
@@ -210,7 +210,7 @@
  =
   OVERLAPPED overlapped;
     DWORD size;
     DWORD flags;
-    int statu=
s;
+    DWORD status;
     bool addr_defined;
     union
     {

-- 
To vie=
w, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2460?usp=3Demail
To uns=
ubscribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project=
: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Id23036489d6b5aabfe0654f8=
18902e9786ebbb8d
Gerrit-Change-Number: 2460
Gerrit-PatchSet: 3
Gerrit-Owner=
: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe=
 <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvan=
c@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforg=
e=2Enet>

--9hpiTDfwkyE=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #3</strong> to the change originally created by Fran=
k Lichtenheld=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2460?usp=3Demail">View Change</a></p><p>The following approvals got outda=
ted and were removed:
Code-Review+2 by R=C4=83zvan Cojocaru</p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">Windows: make overlapped_io-&gt;status a DWORD<br><br>We fill it with G=
etLastError() mostly, so<br>this fits=2E<br><br>While looking at the code, =
fix some other<br>sign conversion warnings related to<br>overlapped_io=2E<b=
r><br>Change-Id: Id23036489d6b5aabfe0654f818902e9786ebbb8d<br>Signed-off-by=
: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>Acked-by: Razvan Coj=
ocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2460<br>Message-Id: &lt;20261222220626=2E26222-1-gert@gr=
eenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-devel=
@lists=2Esourceforge=2Enet/msg42884=2Ehtml<br>Signed-off-by: Gert Doering &=
lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/tun=2Ec<br>M src/ope=
nvpn/win32=2Eh<br>2 files changed, 7 insertions(+), 7 deletions(-)<br><br><=
/pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white=
-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs=
/changes/60/2460/3</pre><pre style=3D"font-family: monospace,monospace; whi=
te-space: pre-wrap;"><span>diff --git a/src/openvpn/tun=2Ec b/src/openvpn/t=
un=2Ec</span><br><span>index 904f3b5=2E=2Ed193a2a 100644</span><br><span>--=
- a/src/openvpn/tun=2Ec</span><br><span>+++ b/src/openvpn/tun=2Ec</span><br=
><span>@@ -3387,13 +3387,13 @@</span><br><span>         tt-&gt;reads=2Ebuf =
=3D tt-&gt;reads=2Ebuf_init;</span><br><span> </span><br><span>         int=
 len =3D maxsize ? maxsize : BLEN(&amp;tt-&gt;reads=2Ebuf);</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-        ASSERT(len &lt;=3D BLEN(&amp;=
tt-&gt;reads=2Ebuf));</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        ASSERT(len &gt; 0 &amp;&amp; len &lt;=3D BLEN(&amp;tt-&gt;reads=
=2Ebuf));</span><br><span> </span><br><span>         /* the overlapped read=
 will signal this event on I/O completion */</span><br><span>         ASSER=
T(ResetEvent(tt-&gt;reads=2Eoverlapped=2EhEvent));</span><br><span> </span>=
<br><span>         status =3D</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-            ReadFile(tt-&gt;hand, BPTR(&amp;tt-&gt;reads=2Ebuf), le=
n, &amp;tt-&gt;reads=2Esize, &amp;tt-&gt;reads=2Eoverlapped);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+            ReadFile(tt-&gt;hand,=
 BPTR(&amp;tt-&gt;reads=2Ebuf), (DWORD)len, &amp;tt-&gt;reads=2Esize, &amp;=
tt-&gt;reads=2Eoverlapped);</span><br><span> </span><br><span>         if (=
status) /* operation completed immediately? */</span><br><span>         {</=
span><br><span>@@ -3408,7 +3408,7 @@</span><br><span>         }</span><br><=
span>         else</span><br><span>         {</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-            const int err =3D GetLastError();</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+            const DWORD e=
rr =3D GetLastError();</span><br><span>             if (err =3D=3D ERROR_IO=
_PENDING) /* operation queued? */</span><br><span>             {</span><br>=
<span>                 tt-&gt;reads=2Eiostate =3D IOSTATE_QUEUED;</span><br=
><span>@@ -3445,7 +3445,7 @@</span><br><span>         /* the overlapped wri=
te will signal this event on I/O completion */</span><br><span>         ASS=
ERT(ResetEvent(tt-&gt;writes=2Eoverlapped=2EhEvent));</span><br><span> </sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-        status =3D WriteF=
ile(tt-&gt;hand, BPTR(&amp;tt-&gt;writes=2Ebuf), BLEN(&amp;tt-&gt;writes=2E=
buf), &amp;tt-&gt;writes=2Esize,</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        status =3D WriteFile(tt-&gt;hand, BPTR(&amp;tt-&gt;wri=
tes=2Ebuf), (DWORD)BLEN(&amp;tt-&gt;writes=2Ebuf), &amp;tt-&gt;writes=2Esiz=
e,</span><br><span>                            &amp;tt-&gt;writes=2Eoverlap=
ped);</span><br><span> </span><br><span>         if (status) /* operation c=
ompleted immediately? */</span><br><span>@@ -3462,7 +3462,7 @@</span><br><s=
pan>         }</span><br><span>         else</span><br><span>         {</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-            const int err=
 =3D GetLastError();</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+            const DWORD err =3D GetLastError();</span><br><span>          =
   if (err =3D=3D ERROR_IO_PENDING) /* operation queued? */</span><br><span=
>             {</span><br><span>                 tt-&gt;writes=2Eiostate =
=3D IOSTATE_QUEUED;</span><br><span>@@ -3487,7 +3487,7 @@</span><br><span> =
int</span><br><span> tun_write_win32(struct tuntap *tt, const struct buffer=
 *buf)</span><br><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-    int err =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    DWORD err =3D 0;</span><br><span>     int status =3D 0;</span><br><s=
pan>     if (overlapped_io_active(&amp;tt-&gt;writes))</span><br><span>    =
 {</span><br><span>diff --git a/src/openvpn/win32=2Eh b/src/openvpn/win32=
=2Eh</span><br><span>index 4a15fb1=2E=2E4609627 100644</span><br><span>--- =
a/src/openvpn/win32=2Eh</span><br><span>+++ b/src/openvpn/win32=2Eh</span><=
br><span>@@ -210,7 +210,7 @@</span><br><span>     OVERLAPPED overlapped;</s=
pan><br><span>     DWORD size;</span><br><span>     DWORD flags;</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-    int status;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    DWORD status;</span><br><span>  =
   bool addr_defined;</span><br><span>     union</span><br><span>     {</sp=
an><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2460?usp=3Demail">change 2460</a>=2E To unsubscribe, or for help =
writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/setti=
ngs?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schem=
a=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http:/=
/schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2460?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: openv=
pn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div st=
yle=3D"display:none"> Gerrit-Change-Id: Id23036489d6b5aabfe0654f818902e9786=
ebbb8d </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2460 </div=
>
<div style=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"disp=
lay:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; =
</div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-=
openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Review=
er: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D=
"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourcefo=
rge=2Enet&gt; </div>

</body></html>
--9hpiTDfwkyE=--


--===============6457359634581796178==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6457359634581796178==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6457359634581796178==--

