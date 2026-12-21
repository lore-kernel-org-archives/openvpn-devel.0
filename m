Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5083B606A333
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 21:30:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=MS0DE/lp;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=IzTD1tma;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=b9XKX/D/;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=PuYDXq6w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=auAee5XjKx6vDZn5TaooJFd+VgnCpZq8Uoe/BzsaieY=; b=MS0DE/lpLJCzUDF+diY5qSLUD8
	jJ04Ul5t5RWHVKKfXRXhitZlmWvZh1pnwpYSCJB6NSb+jHQ46V/FfLpq8qbgZcYDle21mleTMW6QA
	mIQzpP8X684OzPiWlLvkhb3HKhtVBDb/kusS7EIkE7viPTPnrjWm3YW64pA/dBQMNVAQ=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfkxa-000000000wG-0XtI;
	Mon, 21 Dec 2026 21:30:22 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfkxZ-000000000w7-24US
 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 21:30:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=UzA0Q6Q7WCB/C+R/opPn1G2lE9HpjXMYdXGfVOcrN9o=; b=IzTD1tmaEb5Mt9EDMtTwomWQrA
 nG2D0zI5vGBHZtOrQDq30c5KeT++0jcvGHgSTFIdu7g5VKmocrYupw76h0MT338fLc5GS71iqQwwi
 c1sNdhOsYLMQW8B7QeF8l3u1fdfO1gKG1yyIG7ihx8BprJQDBhwjkazu0EyaKNL+fzW4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=UzA0Q6Q7WCB/C+R/opPn1G2lE9HpjXMYdXGfVOcrN9o=; b=b9XKX/D/I8+mxd0koEGHPiXcHg
 V37SYR/TUP0a20SoBrBd0t6xE1a5efktv2KEGVztQyE8/wW0mGrcRT+M7UMQjf0KXf3POUuJCKswn
 JOo6njP3LQTSF/etEmWuvypk7bTDk6jruOk241h5cuk32nXSoiLmNLwrE5K5s3zjMs4w=;
Received: from mail-wm1-f43.google.com ([209.85.128.43])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfkxX-000000007OW-2GPR for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 21:30:21 +0000
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bd8494ac86so1826375e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 13:30:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797888613; x=1798493413; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=UzA0Q6Q7WCB/C+R/opPn1G2lE9HpjXMYdXGfVOcrN9o=;
 b=PuYDXq6w7FnxWLMdfj0Ki5NBSr309jZAaDLziV+LM5esSJO9iGAzIAmDsgz6Y+lagK
 Y/PqHCXI+v0L54IXUpVN7hkshfazHsZQJEQ93zoDut+2iIxcSiqG7qqhdoV421fxNBT/
 HmF6yE1pMKN2B1gvoCmIZPfGxRU4GJCwicRM+dg9/rbBr+TODrMdgfpD0ijPt2TTybhd
 u6YR1IwMRhE0txg4Ng0oMnoNvgYqVJAQpkaoNMFRg7/0e0We4ia6HZ39y8xOA+ENKsjT
 XuCMhoLJXo+WUt1SFeasLZaaqwygS1BC1LzKKB9E2jwab4qS3AY4j0GAEh13g/55by6P
 0yaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797888613; x=1798493413;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UzA0Q6Q7WCB/C+R/opPn1G2lE9HpjXMYdXGfVOcrN9o=;
 b=fn8igwM47e4SHB9l0dGeOKlqS/pVXsOHWAFUzHYJTx21F9yfXQSWVtMifbYKHivHag
 jEQxX5qRNDEppwjtYCeAPYRWauua4vRD8WRcHi1JTtvSq0GyI2ttXtnR/aQ49OxONIxJ
 b9NBuvek6GS5T0IgPBVJ6ew3xxoHONSs9bnLCjMqNLpw/o68SdQVP7+Hb3QXelaTt+Mv
 6hb7603mLhxzGh26B3zYgQmpvjVPlGsIqe0hUu3scsUtLZq2+T6DUHPu/XL55LxufXwR
 ikfysObgxGzum6CG5E7mgmDUiqSVVE2qrCNUmE3dWz2P+C9vfOnsN08gqsFPZ194uhEg
 /oDA==
X-Gm-Message-State: AB4q+uFdJljejb8qGNn8y51HzwohWuZ1DYgBw/n2V9sRA+0jVZXWQKsL
 g4+7gAXZyf9om3B9uQDXO70lIXbNupQiMcHu5iR++JnwKDCxnYneOPTxj+TRm3LrarTs+lZGp9v
 HDwdoc/2Qv3/Q1BLgyg0XeRcMiFwR5NFzIts4pIaNaYZrNPrUgxHGho0NZr0a5HyW3nnAcgZbkq
 UwbUW8Vw==
X-Gm-Gg: AZFdTZdBUjDlvhsK2485YgpCbtkcLhEdCwC2A8hxLFV4yceNBH5Ij0MID9CYQqrRLzN
 V9RwmhDP03zWs3RooCzYfiH1Y/phFaFgirMaUMQSMWug66T/XV8wwUcDBMB8sJkQhzwB0x5dQaj
 rwhn/6r+OH9qSNssWH83dlGpifn5hLQGfhTLHvVcWJQvqEBam7iZcRH6xoGW1pKJ2LsJTKUVZj8
 gxvhJuDev+SLaM1K2gTMO3FVuOFwRVFaaQXrAOdrwfyLYqeaBOUXDpEjPPCEptHRsqlDLZvqBs4
 BTtdIyiENqLVhtOBPsghaUtLhH+Tdzbyux5Vo+bbMVxTgFBjPQsq1OaFpvueeCpimZUOxH2e8ky
 qczAdj9ZCSalmL3CXCUJy6fiX7skQAcMVB0W8CxN9dKG1j8M6CN5nmXgC5eyiaQu+hWBcH+979S
 FK+K0RK3eMChqlRvKHxIc3GVSf3J1YE+i2m2A+1p+aMsG0BMarwRi7pK66SOUTPJLPXGbKwaW0e
 MDpcEcE5NdShCJIz8PWyc5pvPm4HEvvlk1efd+RrzoP3A3+IdTQBe/HSLJKIj+2jUVeLyc8X/KJ
 JRF4zb8PyJ91jYl/p1Temu5suDsaz+v6Wxjv4LofBmmDs7u6aR7Se8pVNJazDC9CLSth6Bl4AF4
 gEPDX7nCMvmzzZAEa3YFfbJP8J3NtG9LBaFQhtzRxOuXS5js1k1RhsvW8dL5cFsL0iUc27OlHo5
 jLitWhxwXulO6du2WH3kI3lEMbPqViTDIjf+LVeA==
X-Received: by 2002:a05:600c:4349:b0:4bc:231a:e655 with SMTP id
 5b1f17b1804b1-4bdcce55d84mr16866035e9.5.1797888612680; 
 Mon, 21 Dec 2026 13:30:12 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef9d2c7288sm14684883f8f.58.2026.12.21.13.30.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 13:30:12 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 21 Dec 2026 21:30:11 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ibb8797d9d09932c39ad3126f556b187095b4a56d
X-Gerrit-Change-Number: 2461
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2461?usp=email>
X-Gerrit-Commit: 019a3b8545f66fb064b71e9119cfd65e5da4e918
References: <gerrit.1797888610000.Ibb8797d9d09932c39ad3126f556b187095b4a56d@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3ODg4NjEwMDAwLkliYjg3OTdkOWQwOTkzMmMzOWFkMzEyNmY1NTZiMTg3MDk1YjRhNTZkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <cdaee227db49ce64eefae8b42c6406b1b2613469-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfkxX-000000007OW-2GPR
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
 openvpn-devel@lists.sourceforge.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============6088714837517062510=="
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6088714837517062510==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="MNg6LoEuiwo="; charset=UTF-8

--MNg6LoEuiwo=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2461?usp=3Demail

to review the following change=2E
=


Change subject: remove const from string_mod_const() return pointer
=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

remove const fro=
m string_mod_const() return pointer

For reasons unknown, string_mod_const(=
) returned a "const char *",
which gets in the way of secure_memzero()ing t=
he memory afterwards
- and there is no function contract of any sort that s=
ays "this memory
must not be overwritten", it's just gc_malloc()'ed=2E

Cha=
nge-Id: Ibb8797d9d09932c39ad3126f556b187095b4a56d
Signed-off-by: Gert Doeri=
ng <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/buffer=2Ec
M src/openvpn/buf=
fer=2Eh
2 files changed, 3 insertions(+), 3 deletions(-)



  git pull ssh:=
//gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/61/2461/1

diff --git a=
/src/openvpn/buffer=2Ec b/src/openvpn/buffer=2Ec
index 126de0c=2E=2E402c5ae=
 100644
--- a/src/openvpn/buffer=2Ec
+++ b/src/openvpn/buffer=2Ec
@@ -1068,=
7 +1068,7 @@
     return true;
 }
 
-const char *
+char *
 string_mod_const=
(const char *str, const unsigned int inclusive, const unsigned int exclusiv=
e,
                  const char replace, struct gc_arena *gc)
 {
diff --git=
 a/src/openvpn/buffer=2Eh b/src/openvpn/buffer=2Eh
index 09ef677=2E=2E4664f=
0e 100644
--- a/src/openvpn/buffer=2Eh
+++ b/src/openvpn/buffer=2Eh
@@ -178=
7,8 +1787,8 @@
  *
  * @return The modified string with characters replaced=
 within the specified range=2E
  */
-const char *string_mod_const(const cha=
r *str, const unsigned int inclusive,
-                             const u=
nsigned int exclusive, const char replace, struct gc_arena *gc);
+char *str=
ing_mod_const(const char *str, const unsigned int inclusive,
+             =
          const unsigned int exclusive, const char replace, struct gc_arena=
 *gc);
 /**@}*/
 
 /**

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2461?usp=3Demail
To unsubscribe, or for help writing mail filter=
s, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Messag=
eType: newchange
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Chang=
e-Id: Ibb8797d9d09932c39ad3126f556b187095b4a56d
Gerrit-Change-Number: 2461
=
Gerrit-PatchSet: 1
Gerrit-Owner: Gert Doering <gert@greenie=2Emuc=2Ede>
Ger=
rit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-=
devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schw=
abe <arne-openvpn@rfc2549=2Eorg>

--MNg6LoEuiwo=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Gert Doering would like Arne =
Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"https:/=
/gerrit=2Eopenvpn=2Enet/c/openvpn/+/2461?usp=3Demail">View Change</a></p><p=
re class=3D"blocks" style=3D"font-family: monospace,monospace; white-space:=
 pre-wrap;">remove const from string_mod_const() return pointer<br><br>For =
reasons unknown, string_mod_const() returned a &quot;const char *&quot;,<br=
>which gets in the way of secure_memzero()ing the memory afterwards<br>- an=
d there is no function contract of any sort that says &quot;this memory<br>=
must not be overwritten&quot;, it&#39;s just gc_malloc()&#39;ed=2E<br><br>C=
hange-Id: Ibb8797d9d09932c39ad3126f556b187095b4a56d<br>Signed-off-by: Gert =
Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/buffer=2Ec<=
br>M src/openvpn/buffer=2Eh<br>2 files changed, 3 insertions(+), 3 deletion=
s(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,mon=
ospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418=
/openvpn refs/changes/61/2461/1</pre><pre style=3D"font-family: monospace,m=
onospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/buffer=2Ec=
 b/src/openvpn/buffer=2Ec</span><br><span>index 126de0c=2E=2E402c5ae 100644=
</span><br><span>--- a/src/openvpn/buffer=2Ec</span><br><span>+++ b/src/ope=
nvpn/buffer=2Ec</span><br><span>@@ -1068,7 +1068,7 @@</span><br><span>     =
return true;</span><br><span> }</span><br><span> </span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-const char *</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+char *</span><br><span> string_mod_const(const char *s=
tr, const unsigned int inclusive, const unsigned int exclusive,</span><br><=
span>                  const char replace, struct gc_arena *gc)</span><br><=
span> {</span><br><span>diff --git a/src/openvpn/buffer=2Eh b/src/openvpn/b=
uffer=2Eh</span><br><span>index 09ef677=2E=2E4664f0e 100644</span><br><span=
>--- a/src/openvpn/buffer=2Eh</span><br><span>+++ b/src/openvpn/buffer=2Eh<=
/span><br><span>@@ -1787,8 +1787,8 @@</span><br><span>  *</span><br><span> =
 * @return The modified string with characters replaced within the specifie=
d range=2E</span><br><span>  */</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-const char *string_mod_const(const char *str, const unsigned int =
inclusive,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-           =
                  const unsigned int exclusive, const char replace, struct =
gc_arena *gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+char =
*string_mod_const(const char *str, const unsigned int inclusive,</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+                       const u=
nsigned int exclusive, const char replace, struct gc_arena *gc);</span><br>=
<span> /**@}*/</span><br><span> </span><br><span> /**</span><br></pre><p>To=
 view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2461?usp=
=3Demail">change 2461</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2461?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: newchange </=
div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: Ibb8797d9d09932c39ad3126f556b187095b4a56d </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2461 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt;=
 </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-d=
evel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerr=
it-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</bod=
y></html>
--MNg6LoEuiwo=--


--===============6088714837517062510==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6088714837517062510==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6088714837517062510==--

