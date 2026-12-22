Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F581606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 22:13:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ewaJLxHi;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=QCXoMYJ7;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=CM6YjRik;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=GDW+vU2y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1PHGw6FA7c9WhaJeqsPho9hkHNuXu7F/Sm9pTxpn+zM=; b=ewaJLxHiI1KXjO/bNB33C697CE
	d8v/32i7zclhHhMacUlSRyozaVdDxi/UHoOc/KJUT/2occ6byUZLLCfzYgI05pA2VANoMnFWj8bdr
	fEhCsYIBkIawu9GqQTU6nMts/cte7c+Oz2TSEBO9Vec51BXIAVT5W8xsHaNZrxFUNj3M=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xg86y-000000006h6-0K9V;
	Tue, 22 Dec 2026 22:13:36 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xg86v-000000006gh-0vgR
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 22:13:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/T6/HGEheys9hamasqyz4/vpYRbpsje1f8lC2AN6eaA=; b=QCXoMYJ7rl/SnfETjQB63O7N9y
 46uvZNwyM16XgGcPAaFIKSmfZqozjIRTKtRqCKu3KUDhqWHS3Quynm87Vb7qsP/hf2i2O2RbQpc/5
 ApMxd7zDk2jl8CXpkt1CmcXJkDhmwBW8UjhXqdy0pKQs48qlHK5Jo+PxUdTUX9iItzwU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/T6/HGEheys9hamasqyz4/vpYRbpsje1f8lC2AN6eaA=; b=CM6YjRikee3LhIc+mh8mlWNf90
 KxO0QLRk7zcJc5iMOKvNg3JiGvZxTmlvy3xdw1/fdg1JPMN9IVnA1qNa6+q9p9CyXbWHLre5ukfGd
 lRTHjl1exmLeeiLtxWrjIVpf2g2NyhKzBZu0z/0Mi64A9SOz5aq5MYePMefK6YEmZXeM=;
Received: from mail-wm1-f51.google.com ([209.85.128.51])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xg86U-000000008G4-0JYO for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 22:13:06 +0000
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bdc862b885so12794925e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 14:13:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797977579; x=1798582379; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=/T6/HGEheys9hamasqyz4/vpYRbpsje1f8lC2AN6eaA=;
 b=GDW+vU2y5cOgd4HUUOWwtGuOBN74rVuovMqxyDg7OsXqbK8tMBfst9ceoqUViSrlyy
 qznOqqyzx+5qyd67xei+U5XxAwrpZ5bFKZGrzd/Hzrn6ULIDlMOSo9D+lpTrATnwHOGF
 uW/Xfk5YT2Ym7FLHQWsKCiQ3HHA7AD55Q9q3xSUXgHQD4m2JevqCoXaEhefpD2ajtLju
 +cvQ7821ABdn8mzlXDFMmw87haDFKTQEfkiygWQDP39grnoflG71RvfVy5oSMIw32c//
 nC04cK7AHi8myhUMis5lv/qqLntiiFSX0SzuWV0O9K5Deq41dt3eql6vUMDbsJQ1wxH+
 glvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797977579; x=1798582379;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=/T6/HGEheys9hamasqyz4/vpYRbpsje1f8lC2AN6eaA=;
 b=nlDibNnWsxnGE0W0YUdCD7nt0DyoDw86eglm1LwgHp3YbwVzr+wrgiGlntVvb7VJyu
 ELbq7DWxVx8qkfJvOaZdkVT025n9E7qCSTsR23ezlqs/v+f8pcvbR3aV5nvryhyXulDY
 khzR8vyDT2e+Uo4KSk77hMLBZWeXyipWJ6hcSIZySqhH7p5rAtAVFIRKHFGjjW2Ghedk
 cGuzQu4IkllRN2Zhts2jSFbzUAkAi7kD9S3CvHYJyG+l0ON0Zhm/hrZyDkPsq8osmJWn
 gEI+Q3vHoFp7IqO1ycLNiMk/2G7UB5TlAqjGZBQee+freU9MpjehHKEhzekQ+i/3uy20
 o3lg==
X-Forwarded-Encrypted: i=1;
 AL+hErHeR/wx5UF8w8e8ZHbdfnf2nFljuJwqotqImxGpV3qEEru39c5ud+mvpgXRkQltSWT0ubEyWdsx57OYLr1P@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFh1YS5v/Bno/F2PYHC6LJWGDXlGwmEMKzUJ06ctpS9OzUO9sWT
 vUydREKdIgMOUYToOvMVTHhXXZie+5PYFCg7zAY3Mwi/knxTAEJe53UvEPZjDOAvxSiTyxrZPju
 Z3Q8NX4ly52mo4WrfKPVFnryZZIIyOWYttwo+e3/H14AWdgC48ZhXVK8jC5XD+6RP4wUnWGM00a
 bdfud52A==
X-Gm-Gg: AZFdTZfpLdOmvHIBId2SYVk9/nHwVacw1hSzqqr/lewm7IxC0EvtPXQAbcelykmzpVj
 BDjoE0fe2AMwelRYvtIjIkI51E2cMIOgFcvP64UX0Oijn74NQUYPXl3XgQCQ6Hi3Pqp2KAnmNWA
 eYGvMCc+KiZ0csgHClNn5aIGcXP6St29WSCCLqByQSZ+X9c7putBwftKGmN5FOPOeJZxYgeXuJG
 v0Sp7wMOZfUdiAJYaJ5rAhyD0XH9ZgGI4PoYkz0y24vlGH9wik04LtZaCqbZOb6LDENC43149vX
 H2hBXZeyoMgqkqX0OJgOmKxKmL3d7ONj6zHjmFtxfFbcWELIuDZbcQLIkmUyyykX7vO4P70y6og
 RupDoVfIAeN7x2vpU9pyH5+xydU/MFnU/uYp1Gj8vUizZ1z/KcVPza/RJNf66JJO+t98upWWvZ4
 eywAkUF6B2wAJsN2POS5sDqZ5cR0XXRArvcyRjkngrnntIh9ji/h1XTSJaZ2mcMf8STqPMuN7ET
 Ue2Ztm4T6iWdr6vqkNirZAKQ12iu/EgS26OCwLsGmEoq7O8FmuwU84+EpEKGQ9SLAJjNVwrJKb0
 A5rzCL8mnNjumDEwfYAQeTCR4JBiNK8n0CBBUjsCTZkiG65IuCe0OTl/HMe6UUF3U8CkMo9n1Qk
 9SDykIM2PG8/l9fApOCQ3fYhpmDcwrE6YLcpAduM3+PBvyio4y6Ix0tr6GmugWvUteCWI1QvYc8
 ylc+ujirwUMEjAUmjGzB3IKLLT6WMUK2Q3Gz7nGA==
X-Received: by 2002:a05:600c:45c3:b0:4bd:ab80:92f5 with SMTP id
 5b1f17b1804b1-4bdcf8aa30bmr65354075e9.15.1797977579305; 
 Tue, 22 Dec 2026 14:12:59 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef56b43259sm25217849f8f.30.2026.12.22.14.12.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 14:12:59 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 22:12:58 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ibb8797d9d09932c39ad3126f556b187095b4a56d
X-Gerrit-Change-Number: 2461
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2461?usp=email>
X-Gerrit-Commit: e23f3e248328ca385353cb8939e2536ea1a26f4a
In-Reply-To: <gerrit.1797888610000.Ibb8797d9d09932c39ad3126f556b187095b4a56d@gerrit.openvpn.net>
References: <gerrit.1797888610000.Ibb8797d9d09932c39ad3126f556b187095b4a56d@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3ODg4NjEwMDAwLkliYjg3OTdkOWQwOTkzMmMzOWFkMzEyNmY1NTZiMTg3MDk1YjRhNTZkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <fa33d5ad4906d775e2d51a9edf9060300d2810eb-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xg86U-000000008G4-0JYO
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: remove const from
 string_mod_const() return pointer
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
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============9043065465248613298=="
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MISSING_HEADERS,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============9043065465248613298==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="1clFy1qQpVE="; charset=UTF-8

--1clFy1qQpVE=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2461?usp=3Demail )

Change subject: remove const from string_mo=
d_const() return pointer
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E

remove const from string_mod_const() return pointer

For reas=
ons unknown, string_mod_const() returned a "const char *",
which gets in th=
e way of secure_memzero()ing the memory afterwards
- and there is no functi=
on contract of any sort that says "this memory
must not be overwritten", it=
's just gc_malloc()'ed=2E

Change-Id: Ibb8797d9d09932c39ad3126f556b187095b4=
a56d
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
Acked-by: Frank =
Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit URL: https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2461
Message-Id: <20261222135716=2E8917-1-gert@greenie=
=2Emuc=2Ede>
URL: https://lore=2Ekernel=2Eorg/openvpn-devel/20261222135716=
=2E8917-1-gert@greenie=2Emuc=2Ede
Signed-off-by: Gert Doering <gert@greenie=
=2Emuc=2Ede>
---
M src/openvpn/buffer=2Ec
M src/openvpn/buffer=2Eh
2 files =
changed, 3 insertions(+), 3 deletions(-)




diff --git a/src/openvpn/buffe=
r=2Ec b/src/openvpn/buffer=2Ec
index 126de0c=2E=2E402c5ae 100644
--- a/src/=
openvpn/buffer=2Ec
+++ b/src/openvpn/buffer=2Ec
@@ -1068,7 +1068,7 @@
     =
return true;
 }
 
-const char *
+char *
 string_mod_const(const char *str, =
const unsigned int inclusive, const unsigned int exclusive,
               =
   const char replace, struct gc_arena *gc)
 {
diff --git a/src/openvpn/buf=
fer=2Eh b/src/openvpn/buffer=2Eh
index 09ef677=2E=2E4664f0e 100644
--- a/sr=
c/openvpn/buffer=2Eh
+++ b/src/openvpn/buffer=2Eh
@@ -1787,8 +1787,8 @@
  *=

  * @return The modified string with characters replaced within the specif=
ied range=2E
  */
-const char *string_mod_const(const char *str, const unsi=
gned int inclusive,
-                             const unsigned int exclus=
ive, const char replace, struct gc_arena *gc);
+char *string_mod_const(cons=
t char *str, const unsigned int inclusive,
+                       const un=
signed int exclusive, const char replace, struct gc_arena *gc);
 /**@}*/
 
=
 /**

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2461?us=
p=3Demail
To unsubscribe, or for help writing mail filters, visit https://g=
errit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: merged
Gerr=
it-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ibb8797d9d09932=
c39ad3126f556b187095b4a56d
Gerrit-Change-Number: 2461
Gerrit-PatchSet: 2
Ge=
rrit-Owner: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: Arne Sc=
hwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <fran=
k@lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esource=
forge=2Enet>

--1clFy1qQpVE=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2461?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">remove const from string_mod_const=
() return pointer<br><br>For reasons unknown, string_mod_const() returned a=
 &quot;const char *&quot;,<br>which gets in the way of secure_memzero()ing =
the memory afterwards<br>- and there is no function contract of any sort th=
at says &quot;this memory<br>must not be overwritten&quot;, it&#39;s just g=
c_malloc()&#39;ed=2E<br><br>Change-Id: Ibb8797d9d09932c39ad3126f556b187095b=
4a56d<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>Ack=
ed-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>Gerrit URL: htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2461<br>Message-Id: &lt;20261222135=
716=2E8917-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://lore=2Ekernel=2Eor=
g/openvpn-devel/20261222135716=2E8917-1-gert@greenie=2Emuc=2Ede<br>Signed-o=
ff-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn=
/buffer=2Ec<br>M src/openvpn/buffer=2Eh<br>2 files changed, 3 insertions(+)=
, 3 deletions(-)<br><br></pre>
<pre style=3D"font-family: monospace,monospa=
ce; white-space: pre-wrap;"><span>diff --git a/src/openvpn/buffer=2Ec b/src=
/openvpn/buffer=2Ec</span><br><span>index 126de0c=2E=2E402c5ae 100644</span=
><br><span>--- a/src/openvpn/buffer=2Ec</span><br><span>+++ b/src/openvpn/b=
uffer=2Ec</span><br><span>@@ -1068,7 +1068,7 @@</span><br><span>     return=
 true;</span><br><span> }</span><br><span> </span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-const char *</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+char *</span><br><span> string_mod_const(const char *str, co=
nst unsigned int inclusive, const unsigned int exclusive,</span><br><span> =
                 const char replace, struct gc_arena *gc)</span><br><span> =
{</span><br><span>diff --git a/src/openvpn/buffer=2Eh b/src/openvpn/buffer=
=2Eh</span><br><span>index 09ef677=2E=2E4664f0e 100644</span><br><span>--- =
a/src/openvpn/buffer=2Eh</span><br><span>+++ b/src/openvpn/buffer=2Eh</span=
><br><span>@@ -1787,8 +1787,8 @@</span><br><span>  *</span><br><span>  * @r=
eturn The modified string with characters replaced within the specified ran=
ge=2E</span><br><span>  */</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-const char *string_mod_const(const char *str, const unsigned int inclu=
sive,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                =
             const unsigned int exclusive, const char replace, struct gc_ar=
ena *gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+char *stri=
ng_mod_const(const char *str, const unsigned int inclusive,</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+                       const unsign=
ed int exclusive, const char replace, struct gc_arena *gc);</span><br><span=
> /**@}*/</span><br><span> </span><br><span> /**</span><br></pre><p>To view=
, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2461?usp=3Dem=
ail">change 2461</a>=2E To unsubscribe, or for help writing mail filters, v=
isit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settin=
gs</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><=
div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewActio=
n"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2461?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div=
></div>

<div style=3D"display:none"> Gerrit-MessageType: merged </div>
<di=
v style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"disp=
lay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit=
-Change-Id: Ibb8797d9d09932c39ad3126f556b187095b4a56d </div>
<div style=3D"=
display:none"> Gerrit-Change-Number: 2461 </div>
<div style=3D"display:none=
"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Ger=
t Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none=
"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
=
<div style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@l=
ichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn=
-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></htm=
l>
--1clFy1qQpVE=--


--===============9043065465248613298==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============9043065465248613298==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============9043065465248613298==--

