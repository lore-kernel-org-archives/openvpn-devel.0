Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E049606A31D
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 10:24:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=HitIU3Tq;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=k4zqTeta;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=lu2eeTdm;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=IhKnxlfF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=kuDyb7P6FX3QBBOjWGARfmagmi2sDChBAVx+pb7douY=; b=HitIU3TqsEh5BLiyvhj0wmT4vn
	T3eEBuoCsXRYk2x59tScmEV4nHKf78RNDF4kwt3Aek3mABuSwOWgKGOPL2jfXZ45eyHpu8tOrHwDa
	Ke/vwBCvbzMsOwKFAnFjyWg8DusL4WF4ywc2YCf0D5KxVu3v+pg6O+4h4KEIGR3cn9I4=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd3E0-000000003WB-2omF;
	Mon, 14 Dec 2026 10:24:08 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xd3Dz-000000003Vx-1LGJ
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 10:24:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=7PQExI08v+895wAVa7Q7zSvd5GRfImDvonpphld8V6o=; b=k4zqTetaWzzmHuKfLYKVbJOJxx
 RGj0PgIqP0jBL50mnUoj29NfmRcx3e1Uvho0XsCYatvLJ3P+p+ARseOBUz6u+ArjDHKpSdLMbEA6K
 Msa+2Rn6SA/+Wz2uqdmDk04Y35lUKoVNbLMR6jN1EF2KlAY0u99MlQXXx+Rvm8Gq3IV0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=7PQExI08v+895wAVa7Q7zSvd5GRfImDvonpphld8V6o=; b=lu2eeTdm1I3O7tQJWa7Byt1YmE
 UQ90CSrilHmOv2ly0D9wK1YqXWSehgonEuRV//91bVNB7ocrr6DkBvb++o+OgRhRpibeKZXN3iDaP
 MoQA4gOxoJ/iOeJyFj5CVEjELn/a9W9Gf4AwsOcxhZFvwod97JykFUJLtVA3sbDqPBEY=;
Received: from mail-wr1-f43.google.com ([209.85.221.43])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xd3Dx-000000000GF-3mfo for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 10:24:07 +0000
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4a68190a2a7so2673022f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 02:24:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797243839; x=1797848639; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=7PQExI08v+895wAVa7Q7zSvd5GRfImDvonpphld8V6o=;
 b=IhKnxlfF9YZBfqf0kLSLIWnnT84CLEOG80eHoQyfCUcQ/sQdhTMfbnNJNAgyrWV9MG
 hZ6uE1zk5L8iB4739ERdvuJQd+qH/NrcKLtvvO2p4Iu28scD3dkzkMvRTa8BsuvQdiWW
 OFUeZHke9dC5fMnomh0CwKJp4xxiZq+CYdiH7yX8oeJwQB0KSNk/fg6LuWtyCXQlZDfJ
 pPTvC2mONlZh1VhQvPRWueGyq2O6TTlt5/4ZxXKX/uzdy1qWL80lnsZwcZTYspr+qxPt
 ERqhgjobESZerTzRwBvPDA0Xnhl3HBgKqwaUFKWvIcqPZLmvZI57G3YGDMN7B87qD9Z1
 pzbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797243839; x=1797848639;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7PQExI08v+895wAVa7Q7zSvd5GRfImDvonpphld8V6o=;
 b=TWfz65yOwEYTioJfoKTfNWAOCabD5l3PEBrN+5r3lPQ8+MjGIxIsEdtv73KiLTCeHz
 cUMYx1kFLzv+5NFCsfYGaTvIJ0FfsOVPSgBuUCYz6hseHMI0zXu3AO0IkebxCELN5wc7
 1hU/wrp3e7AJ8L5s6n2jWhtYRe/FVaBpHy6Ae42p4imzCsP5qGHrQK/ySyVpJxRy3MQ1
 2Oo2qjgaZ37GMHnB8ExUHn1/HQUhC3rSnQV603ZbKhIyOvyOYdCrYErUZOZLQdcN3PKA
 fKlDd9Ey7GdJzXzSx3mZmLUgtfUelYlDTEcSDd9yIzuOUbqvlpO0VM1bYgGTOULFVGwr
 uWSA==
X-Gm-Message-State: AB4q+uHTXGVrjttH99quCASXFmZGjhPUN1e4RiRnKivr9XR46usqaPWJ
 ZfNbl/kqxKDX/MxQaIDVkNNxhdVVl8/jLUDhtxhaO4+l+2V4RR2cMW/INHni/WwwRFvyl2CMuF9
 Qpdp/PCiFuZimt2jfQN3nymo3fycDaMy4zrGM3EOOXtuGxOW4W/DqDWks/xlap9UQHhaz1R3elc
 pcb62kCg==
X-Gm-Gg: AZFdTZeroOi7FXhzzvswfRRzS8T5ss+x+lwASPzDEWF/KXear1dCpZCTNFiy7K4IA8s
 QQ1B7aMbfwuSw/08S/4YZLkPFZItm1e83PJU86bct912H7XzLix4rsfwyBTJRBbMy18zN8Rfi3G
 nxc1D+BsTWYiCfNOKmdqoNK4iXLlJYAa++MXpELYG0VRWrwFDnMLOgDNjYr/GoG4aoJS7Ig94iS
 j5JCvUgTOAiJAkylzS6CdY7WszVUFT8KDgKGOUcg4eQU1GWM/tAkQY4oFQxhu6GVClbxgRIvftj
 XjqtcltY2rNa3oSj3NzYU8l9Bc99Q1ixBafeZaTVB6FFsBGB3LxbY42daMsG0l23c1K6eXpSCYg
 CHrKXylTx7IKx4r001WRSFlOlXKkeTi9dhP+CXfSXU00QxlwkH5GVIvKs3WsCoxs1urQ2ShRe47
 mYQYpCF2jMDFGK7Gp3jkARPe3YNwxKWnzZIyRqPChR0VIxlp4VZ9yEyweooFXjUV6SfI4KvtBfY
 Sy0GnOUoKlqq78/P/OxUY1xxSE0IyfZxKW2sp0HT1pxDfDuRWg0SjF8zczs7X+k3J0NIfE0TF9P
 hhGLm51VrnAbPWosyeOh2fGed1dxOsL8L3IATl05+uDnQ3UfaEiipA35WkC/2drBMWYEt91acgi
 dIQbpnJ4fLRoZEheqJhGu1mIu3LcHgpjWUO/Ib3NYL66xz0ygQFkUL9clbUovdm5x5OvazSsdpb
 emCzKN28YZj3wsSMtFo50aP3aTQF7PjsVSYU/zow==
X-Received: by 2002:a05:6000:2309:b0:4a6:4862:28fc with SMTP id
 ffacd0b85a97d-4e5572ea5b3mr9111044f8f.7.1797243839139; 
 Mon, 14 Dec 2026 02:23:59 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c6d97cfsm9300608f8f.27.2026.12.14.02.23.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 02:23:58 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 10:23:58 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I94e38b62d2429d0a0a596cdab0e419af870d1e78
X-Gerrit-Change-Number: 2427
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2427?usp=email>
X-Gerrit-Commit: bc3c6ed218a95a90553c8bb3203bcd3dc28f27a2
References: <gerrit.1797243837000.I94e38b62d2429d0a0a596cdab0e419af870d1e78@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MjQzODM3MDAwLkk5NGUzOGI2MmQyNDI5ZDBhMGE1OTZjZGFiMGU0MTlhZjg3MGQxZTc4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <7d8688f44db3ef8084ca53160958320a3b1f2beb-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xd3Dx-000000000GF-3mfo
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: probe: Initialize
 the TLV value buffer in probe_*_find()
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Lev Stipakov \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: lstipakov@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Lev Stipakov \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============9158015040755549147=="
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============9158015040755549147==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="6uG1ytyraTY="; charset=UTF-8

--6uG1ytyraTY=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2427?usp=3Demail

to review the following change=2E
=


Change subject: probe: Initialize the TLV value buffer in probe_*_find()
=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

probe: Initia=
lize the TLV value buffer in probe_*_find()

probe_tlv_find() sets the valu=
e only when it returns true, but gcc 13
for mingw at -O3 does not see that =
and fails the Release build with
-Werror=3Dmaybe-uninitialized=2E

Change-I=
d: I94e38b62d2429d0a0a596cdab0e419af870d1e78
Signed-off-by: Lev Stipakov <l=
ev@openvpn=2Enet>
---
M src/openvpn/probe=2Ec
1 file changed, 2 insertions(=
+), 2 deletions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn=
 refs/changes/27/2427/1

diff --git a/src/openvpn/probe=2Ec b/src/openvpn/p=
robe=2Ec
index f7d8f12=2E=2E138853d 100644
--- a/src/openvpn/probe=2Ec
+++ =
b/src/openvpn/probe=2Ec
@@ -141,7 +141,7 @@
 bool
 probe_request_find(struc=
t buffer *payload, struct probe_request *req)
 {
-    struct buffer value;
=
+    struct buffer value =3D { 0 };
     return probe_tlv_find(payload, TLV=
_TYPE_PROBE_REQUEST, &value)
            && probe_request_read(&value, req)=
;
 }
@@ -149,7 +149,7 @@
 bool
 probe_reply_find(struct buffer *payload, st=
ruct probe_reply *reply)
 {
-    struct buffer value;
+    struct buffer va=
lue =3D { 0 };
     return probe_tlv_find(payload, TLV_TYPE_PROBE_REPLY, &v=
alue)
            && probe_reply_read(&value, reply);
 }

-- 
To view, visi=
t https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2427?usp=3Demail
To unsubscrib=
e, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/s=
ettings?usp=3Demail

Gerrit-MessageType: newchange
Gerrit-Project: openvpn
=
Gerrit-Branch: master
Gerrit-Change-Id: I94e38b62d2429d0a0a596cdab0e419af87=
0d1e78
Gerrit-Change-Number: 2427
Gerrit-PatchSet: 1
Gerrit-Owner: Lev Stip=
akov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rf=
c2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2E=
net>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--6uG1ytyraTY=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Lev Stipakov would like Arne =
Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"https:/=
/gerrit=2Eopenvpn=2Enet/c/openvpn/+/2427?usp=3Demail">View Change</a></p><p=
re class=3D"blocks" style=3D"font-family: monospace,monospace; white-space:=
 pre-wrap;">probe: Initialize the TLV value buffer in probe_*_find()<br><br=
>probe_tlv_find() sets the value only when it returns true, but gcc 13<br>f=
or mingw at -O3 does not see that and fails the Release build with<br>-Werr=
or=3Dmaybe-uninitialized=2E<br><br>Change-Id: I94e38b62d2429d0a0a596cdab0e4=
19af870d1e78<br>Signed-off-by: Lev Stipakov &lt;lev@openvpn=2Enet&gt;<br>--=
-<br>M src/openvpn/probe=2Ec<br>1 file changed, 2 insertions(+), 2 deletion=
s(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,mon=
ospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418=
/openvpn refs/changes/27/2427/1</pre><pre style=3D"font-family: monospace,m=
onospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/probe=2Ec =
b/src/openvpn/probe=2Ec</span><br><span>index f7d8f12=2E=2E138853d 100644</=
span><br><span>--- a/src/openvpn/probe=2Ec</span><br><span>+++ b/src/openvp=
n/probe=2Ec</span><br><span>@@ -141,7 +141,7 @@</span><br><span> bool</span=
><br><span> probe_request_find(struct buffer *payload, struct probe_request=
 *req)</span><br><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-    struct buffer value;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    struct buffer value =3D { 0 };</span><br><span>     return pro=
be_tlv_find(payload, TLV_TYPE_PROBE_REQUEST, &amp;value)</span><br><span>  =
          &amp;&amp; probe_request_read(&amp;value, req);</span><br><span> =
}</span><br><span>@@ -149,7 +149,7 @@</span><br><span> bool</span><br><span=
> probe_reply_find(struct buffer *payload, struct probe_reply *reply)</span=
><br><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    stru=
ct buffer value;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 struct buffer value =3D { 0 };</span><br><span>     return probe_tlv_find(=
payload, TLV_TYPE_PROBE_REPLY, &amp;value)</span><br><span>            &amp=
;&amp; probe_reply_read(&amp;value, reply);</span><br><span> }</span><br></=
pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2427?usp=3Demail">change 2427</a>=2E To unsubscribe, or for help writing m=
ail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg=
/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=
=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2427?usp=3Demail"/><meta itemprop=3D"name" content=3D"Vi=
ew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: =
newchange </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div=
>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"d=
isplay:none"> Gerrit-Change-Id: I94e38b62d2429d0a0a596cdab0e419af870d1e78 <=
/div>
<div style=3D"display:none"> Gerrit-Change-Number: 2427 </div>
<div s=
tyle=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none=
"> Gerrit-Owner: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt=
;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </d=
iv>

</body></html>
--6uG1ytyraTY=--


--===============9158015040755549147==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============9158015040755549147==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============9158015040755549147==--

