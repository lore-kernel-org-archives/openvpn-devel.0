Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C26C56071079
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:37:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=V5RtUmi8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=g7TC6qsv;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Ftnh8uoB;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=WeaU9SyJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=kg+YtZitw/JHerXE/DxKlcdxCS2CQDlplN/SuYlrQkg=; b=V5RtUmi8EQp/QRYLjbtNzWmH60
	5Ej709NVi7OLIDcDMt5uDlh6tKMncKOJwER5KNHT9tfLhsUGRmzhrUMQIzAenbCStSWfMLAI/oybR
	c7jvS8hje+s7sof5C700XbCj6VvUf04d98ODRGvKtVfbcsnTMeonbyUg4KoVTKUepHZQ=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfhJk-000000006Oq-1soS;
	Mon, 21 Dec 2026 17:37:00 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfhJi-000000006OZ-27P7
 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 17:36:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=LM7PTI72bBoysoAFH9jjdBuT5aMDlwf0H6OuI7pP+AM=; b=g7TC6qsvsrsU1ZqkI1pNw4pErq
 qlW6iTwd9fMqd+LWcgPYarkTBJ70361pP72s/lruXWqlaEOV85fdOFcmcgNklAiMvtQXSEh014GBU
 G42DEazacWnKrkwV8b/pV9Bv1lO59qBpeMHJdiiq2hhdIZfi05M8aKF6eer2kwLYnfcQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=LM7PTI72bBoysoAFH9jjdBuT5aMDlwf0H6OuI7pP+AM=; b=Ftnh8uoBUHEgOcqU7VEl/lCX8n
 BwFsBEOuJSpRwtfLrgBMl0alRe+JouvDz9oG5lWSWN63LHlisvAh4rA1E7uOmssZs8Uo5WBAh8TTZ
 o8YkIQKrrFosChKJfiAiavfJlXtNeO1OwOfMMoZzWCT5grOSGamCktGxs9LsHHhEI1HI=;
Received: from mail-wm1-f47.google.com ([209.85.128.47])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfhJh-000000000ER-2beg for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 17:36:58 +0000
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bc2a925194so181825e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 09:36:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797874611; x=1798479411; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=LM7PTI72bBoysoAFH9jjdBuT5aMDlwf0H6OuI7pP+AM=;
 b=WeaU9SyJu+/tmSaryTV6aF9+ZZab0H7i2jMIaABj9gbrMSBqzUhemZpCvmDuWHK5Xn
 xxqh8sJe32iR/k+n+vWh+qyckHSwUCjFbyWI0hDpUiZkpLvBVEPFk6eDUHXPvjwDFhud
 CRdTONYGzQtNlQFPY2y6LzJkm/L31W33MZYPSNnLcL4N9tvMxz/QaMfyFwskYqxEM/a2
 cyoWo4Q7V6VH15StFRTYeDgaIEyylZ6aBxdfs8CAwk2SLHelZRkObGood1fRnpmpufLk
 iM+/qHCLg+aDK3p+cqYpVr6bfB2qvMtusiV0DVytM9Cd3M1mXXXqzRVtIMagfPoV0wby
 YBdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797874611; x=1798479411;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LM7PTI72bBoysoAFH9jjdBuT5aMDlwf0H6OuI7pP+AM=;
 b=rUU8+eJ8R131Zy74i0fd6eIu3/LH5Uu6JEMqgu6n4apWutXfVOfnufaJ4V9fuzEckF
 iC394FIdMAP550yDIozyC+tXJA8TELLP+AW70ZRTAXeiiVEKrOSEvycs0bSp2zCv23K7
 /CSrbZtMZFK192iuvmfjrb5MoC8GKkP0zZdeX0wzSegAV7ODj47saqC3E8S6EcW/yodf
 Xxz+G7P5TiyU8ntg18KrtzkvY9yyWLgD6X3QUY9BlMIzrkYyi2lMarC0I4fv7CzN+dAY
 kTE71f2cSbFfwZRMgdfVcrI2ODzrSpEeplTqfHU/S537BG3O89ZX0ms6J6++TCuyiFFn
 3lPA==
X-Gm-Message-State: AB4q+uEDy9XzVmMvpNeQS2hMHYoBpF1WUoXJNhx18j2JTV7hy2RZNbQ7
 GormwJdpgweOlkhVnZEINx05mQvta1YbXMVwKEN5n5C5Td7dECWMkz28QTykdqzq/YJuFexzyOQ
 gsxt/moNBzK0NSquBWDyXnSC2wcGXm9p6aDoUsXY2TRv+jaRhk6iqy4AYuZQQ9uF4Do4/JM3Rry
 JKGwDFIw==
X-Gm-Gg: AZFdTZdzuurWwUC9eZ3RgkS1MvqLfebvUtvZu4re5Oixw+JrULUMS1pi6Ro1cqM6Psl
 Y+DmCnmV06V/jHnkMn59IawCLHIvJJ/dieyj618s318z3UF1By8J6VdqqlDyYRJEwmQnYBh/oiX
 Zv5Kl9WrZ1jg6R4g4eFBnE+w4MSLadjHL8SY2bXUxASTjLBbXGr96ab2H+Il4kjCbHcgIFPKJDo
 t0eCzkBeL3ViGFsiBVz1TgfALQNqHml6FaJ0kAPVcWexAleqO14gQV19tlt5RIu2K9/9iuTya8B
 YAKhZG1WwxDLGOhIYOnZtqcbP3v6w0t0LDJYthG3s8xswWE/4BJqQfzguVifvx6s38LUpo+Fn2Y
 oKedA9hVJFuXIoOS3qxO1CS+haEvOv/i/OSfwoqFcYmXCAK6AXv0gPYHF+vUasu8b/7zB9zLUi+
 UXtwQMhKOwjKYiNVxDEXJQKE2OIXfUXBtrgQswX4Co9WOj1Fxd+7wj0FLZhmsfROR06Io7hRv8O
 f0eeRtJb9x6ecz+ztraPNspCa4nQj1E0iP7Hn7XEjxRbKYjZ/q8+WXNH+Cq7F8Jnw52SBHE12Wh
 +enKkXpImZzrmu7pa99Ieowb+vM1GXRbHH+HF5E5XTvghMjetxA8AO96bYEvarjBWlmtUDqezn8
 bGPhEX2QuwUIgVYoozgujPJffWJlelLEfVPV6vLI3hc32fhm3wTvToaYKAtr8VQGjRYWQBO5G2f
 A+we1F4kJ2sk2+MwqHmZpV9dkB41BgSiLLX7DT0c4=
X-Received: by 2002:a05:600c:4692:b0:4bc:549a:d53 with SMTP id
 5b1f17b1804b1-4bdb2540394mr144300955e9.5.1797874610350; 
 Mon, 21 Dec 2026 09:36:50 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2e934bsm229991885e9.3.2026.12.21.09.36.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 09:36:50 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 21 Dec 2026 17:36:49 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Id23036489d6b5aabfe0654f818902e9786ebbb8d
X-Gerrit-Change-Number: 2460
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2460?usp=email>
X-Gerrit-Commit: e8519c5c4fa3b32837f8412bdca748b04cf38e64
References: <gerrit.1797874601000.Id23036489d6b5aabfe0654f818902e9786ebbb8d@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3ODc0NjAxMDAwLklkMjMwMzY0ODlkNmI1YWFiZmUwNjU0ZjgxODkwMmU5Nzg2ZWJiYjhkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <60febebfeadb2a9a32b1cf541a53de7250d1acb4-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfhJh-000000000ER-2beg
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
From: "Frank Lichtenheld \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============0601702360459862201=="
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0601702360459862201==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="erifqVt9veI="; charset=UTF-8

--erifqVt9veI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2460?usp=3Demail

to review the following change=2E
=


Change subject: Windows: make overlapped_io->status a DWORD
=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

Windows: make overlapped_=
io->status a DWORD

We fill it with GetLastError() mostly, so
this fits=2E
=

While looking at the code, fix some other
sign conversion warnings related=
 to
overlapped_io=2E

Change-Id: Id23036489d6b5aabfe0654f818902e9786ebbb8d
=
Signed-off-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
---
M src/openvp=
n/tun=2Ec
M src/openvpn/win32=2Eh
2 files changed, 7 insertions(+), 7 delet=
ions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/chang=
es/60/2460/1

diff --git a/src/openvpn/tun=2Ec b/src/openvpn/tun=2Ec
index =
cfe3e84=2E=2Ef6fbda8 100644
--- a/src/openvpn/tun=2Ec
+++ b/src/openvpn/tun=
=2Ec
@@ -3387,13 +3387,13 @@
         tt->reads=2Ebuf =3D tt->reads=2Ebuf_i=
nit;
 
         int len =3D maxsize ? maxsize : BLEN(&tt->reads=2Ebuf);
-  =
      ASSERT(len <=3D BLEN(&tt->reads=2Ebuf));
+        ASSERT(len > 0 && l=
en <=3D BLEN(&tt->reads=2Ebuf));
 
         /* the overlapped read will sig=
nal this event on I/O completion */
         ASSERT(ResetEvent(tt->reads=2E=
overlapped=2EhEvent));
 
         status =3D
-            ReadFile(tt->hand=
, BPTR(&tt->reads=2Ebuf), len, &tt->reads=2Esize, &tt->reads=2Eoverlapped);=

+            ReadFile(tt->hand, BPTR(&tt->reads=2Ebuf), (DWORD)len, &tt->r=
eads=2Esize, &tt->reads=2Eoverlapped);
 
         if (status) /* operation =
completed immediately? */
         {
@@ -3408,7 +3408,7 @@
         }
     =
    else
         {
-            const int err =3D GetLastError();
+       =
     const DWORD err =3D GetLastError();
             if (err =3D=3D ERROR_=
IO_PENDING) /* operation queued? */
             {
                 tt->rea=
ds=2Eiostate =3D IOSTATE_QUEUED;
@@ -3445,7 +3445,7 @@
         /* the over=
lapped write will signal this event on I/O completion */
         ASSERT(Re=
setEvent(tt->writes=2Eoverlapped=2EhEvent));
 
-        status =3D WriteFil=
e(tt->hand, BPTR(&tt->writes=2Ebuf), BLEN(&tt->writes=2Ebuf), &tt->writes=
=2Esize,
+        status =3D WriteFile(tt->hand, BPTR(&tt->writes=2Ebuf), (=
DWORD)BLEN(&tt->writes=2Ebuf), &tt->writes=2Esize,
                        =
    &tt->writes=2Eoverlapped);
 
         if (status) /* operation complete=
d immediately? */
@@ -3462,7 +3462,7 @@
         }
         else
         {=

-            const int err =3D GetLastError();
+            const DWORD er=
r =3D GetLastError();
             if (err =3D=3D ERROR_IO_PENDING) /* oper=
ation queued? */
             {
                 tt->writes=2Eiostate =3D I=
OSTATE_QUEUED;
@@ -3487,7 +3487,7 @@
 int
 tun_write_win32(struct tuntap *t=
t, const struct buffer *buf)
 {
-    int err =3D 0;
+    DWORD err =3D 0;
 =
    int status =3D 0;
     if (overlapped_io_active(&tt->writes))
     {
di=
ff --git a/src/openvpn/win32=2Eh b/src/openvpn/win32=2Eh
index 4a15fb1=2E=
=2E4609627 100644
--- a/src/openvpn/win32=2Eh
+++ b/src/openvpn/win32=2Eh
@=
@ -210,7 +210,7 @@
     OVERLAPPED overlapped;
     DWORD size;
     DWORD =
flags;
-    int status;
+    DWORD status;
     bool addr_defined;
     uni=
on
     {

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/24=
60?usp=3Demail
To unsubscribe, or for help writing mail filters, visit http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newcha=
nge
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Id23036=
489d6b5aabfe0654f818902e9786ebbb8d
Gerrit-Change-Number: 2460
Gerrit-PatchS=
et: 1
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Revi=
ewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <o=
penvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arn=
e-openvpn@rfc2549=2Eorg>

--erifqVt9veI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld would like =
Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2460?usp=3Demail">View Change</a><=
/p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;">Windows: make overlapped_io-&gt;status a DWORD<br><br>We f=
ill it with GetLastError() mostly, so<br>this fits=2E<br><br>While looking =
at the code, fix some other<br>sign conversion warnings related to<br>overl=
apped_io=2E<br><br>Change-Id: Id23036489d6b5aabfe0654f818902e9786ebbb8d<br>=
Signed-off-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>---<br>=
M src/openvpn/tun=2Ec<br>M src/openvpn/win32=2Eh<br>2 files changed, 7 inse=
rtions(+), 7 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-=
family: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=
=2Eopenvpn=2Enet:29418/openvpn refs/changes/60/2460/1</pre><pre style=3D"fo=
nt-family: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/=
src/openvpn/tun=2Ec b/src/openvpn/tun=2Ec</span><br><span>index cfe3e84=2E=
=2Ef6fbda8 100644</span><br><span>--- a/src/openvpn/tun=2Ec</span><br><span=
>+++ b/src/openvpn/tun=2Ec</span><br><span>@@ -3387,13 +3387,13 @@</span><b=
r><span>         tt-&gt;reads=2Ebuf =3D tt-&gt;reads=2Ebuf_init;</span><br>=
<span> </span><br><span>         int len =3D maxsize ? maxsize : BLEN(&amp;=
tt-&gt;reads=2Ebuf);</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
       ASSERT(len &lt;=3D BLEN(&amp;tt-&gt;reads=2Ebuf));</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        ASSERT(len &gt; 0 &amp;&amp; =
len &lt;=3D BLEN(&amp;tt-&gt;reads=2Ebuf));</span><br><span> </span><br><sp=
an>         /* the overlapped read will signal this event on I/O completion=
 */</span><br><span>         ASSERT(ResetEvent(tt-&gt;reads=2Eoverlapped=2E=
hEvent));</span><br><span> </span><br><span>         status =3D</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-            ReadFile(tt-&gt;hand,=
 BPTR(&amp;tt-&gt;reads=2Ebuf), len, &amp;tt-&gt;reads=2Esize, &amp;tt-&gt;=
reads=2Eoverlapped);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+            ReadFile(tt-&gt;hand, BPTR(&amp;tt-&gt;reads=2Ebuf), (DWORD)le=
n, &amp;tt-&gt;reads=2Esize, &amp;tt-&gt;reads=2Eoverlapped);</span><br><sp=
an> </span><br><span>         if (status) /* operation completed immediatel=
y? */</span><br><span>         {</span><br><span>@@ -3408,7 +3408,7 @@</spa=
n><br><span>         }</span><br><span>         else</span><br><span>      =
   {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            const=
 int err =3D GetLastError();</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+            const DWORD err =3D GetLastError();</span><br><span>  =
           if (err =3D=3D ERROR_IO_PENDING) /* operation queued? */</span><=
br><span>             {</span><br><span>                 tt-&gt;reads=2Eios=
tate =3D IOSTATE_QUEUED;</span><br><span>@@ -3445,7 +3445,7 @@</span><br><s=
pan>         /* the overlapped write will signal this event on I/O completi=
on */</span><br><span>         ASSERT(ResetEvent(tt-&gt;writes=2Eoverlapped=
=2EhEvent));</span><br><span> </span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-        status =3D WriteFile(tt-&gt;hand, BPTR(&amp;tt-&gt;writes=
=2Ebuf), BLEN(&amp;tt-&gt;writes=2Ebuf), &amp;tt-&gt;writes=2Esize,</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        status =3D WriteFil=
e(tt-&gt;hand, BPTR(&amp;tt-&gt;writes=2Ebuf), (DWORD)BLEN(&amp;tt-&gt;writ=
es=2Ebuf), &amp;tt-&gt;writes=2Esize,</span><br><span>                     =
       &amp;tt-&gt;writes=2Eoverlapped);</span><br><span> </span><br><span>=
         if (status) /* operation completed immediately? */</span><br><span=
>@@ -3462,7 +3462,7 @@</span><br><span>         }</span><br><span>         =
else</span><br><span>         {</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-            const int err =3D GetLastError();</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+            const DWORD err =3D GetLast=
Error();</span><br><span>             if (err =3D=3D ERROR_IO_PENDING) /* o=
peration queued? */</span><br><span>             {</span><br><span>        =
         tt-&gt;writes=2Eiostate =3D IOSTATE_QUEUED;</span><br><span>@@ -34=
87,7 +3487,7 @@</span><br><span> int</span><br><span> tun_write_win32(struc=
t tuntap *tt, const struct buffer *buf)</span><br><span> {</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-    int err =3D 0;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    DWORD err =3D 0;</span><br><span>  =
   int status =3D 0;</span><br><span>     if (overlapped_io_active(&amp;tt-=
&gt;writes))</span><br><span>     {</span><br><span>diff --git a/src/openvp=
n/win32=2Eh b/src/openvpn/win32=2Eh</span><br><span>index 4a15fb1=2E=2E4609=
627 100644</span><br><span>--- a/src/openvpn/win32=2Eh</span><br><span>+++ =
b/src/openvpn/win32=2Eh</span><br><span>@@ -210,7 +210,7 @@</span><br><span=
>     OVERLAPPED overlapped;</span><br><span>     DWORD size;</span><br><sp=
an>     DWORD flags;</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
   int status;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    D=
WORD status;</span><br><span>     bool addr_defined;</span><br><span>     u=
nion</span><br><span>     {</span><br></pre><p>To view, visit <a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2460?usp=3Demail">change 2460</a>=
=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div it=
emscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itempr=
op=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D=
"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2460?usp=3Demail"/=
><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=
=3D"display:none"> Gerrit-MessageType: newchange </div>
<div style=3D"displ=
ay:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerri=
t-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Id23=
036489d6b5aabfe0654f818902e9786ebbb8d </div>
<div style=3D"display:none"> G=
errit-Change-Number: 2460 </div>
<div style=3D"display:none"> Gerrit-PatchS=
et: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &=
lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-R=
eviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourc=
eforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne=
 Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--erifqVt9veI=--


--===============0601702360459862201==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0601702360459862201==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0601702360459862201==--

