Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F01606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 22:13:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=V1NoXITU;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=kLXyQkaC;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ghIUqrSj;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=SYI7vDKS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AnCYiLjYUSDMCzqz+hVQcDv3j5+tQD8H4xKtgGdmxtc=; b=V1NoXITUv4iIk2JcITFysWHd3/
	TefctXDLJk8ihOS3WzFDR4/c8kRvuNv3YSUlL0R38Tcx61uSphhrT82Hw+Jdz5CoXEDkyB+9YkX1Q
	jAcXaevOrHlTwbeeItBtxg5h6L9xOlP4EZcqMta1wypFedxwFSFNTTmX3WtJxnU/ogIE=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xg86v-000000004ud-3yw1;
	Tue, 22 Dec 2026 22:13:33 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xg86v-000000004uF-0vaj
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 22:13:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=MffBfahixl9dYQ4A2O61u2iJqRLYcd4oAeI80JTc0uw=; b=kLXyQkaCTqwrLkvS0s4kbbQW2Z
 UmZUlHU8zCSi071cgyPcdanVbWhalJLDKAGVgcBSNVrK1Pg7hDainTsDWBK+bWJnMXzYlA08sCdPk
 18zJlatTlVQkdNTA9J/fqtGl1RLPRjNNqY5sMTbo1DAwkB91poFlD1n4wM6OePuw5JLM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=MffBfahixl9dYQ4A2O61u2iJqRLYcd4oAeI80JTc0uw=; b=ghIUqrSjuxRzWyY2clPp2TKajQ
 5KS2ZOAFTAFVw1JG+t79Z4yHq7iVbcXi7oGB9gLPqmTRN3ANcF2V+7MCgagMZ38OUDWgI2ylNzUHi
 WR87R3zfOSIeTKNJDKUaUPJ6Vv8mU/blI3RkQ6Dbu/zlBOFKgzzc90bMwLRauYxBh9/k=;
Received: from mail-wr1-f43.google.com ([209.85.221.43])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xg86T-000000001S3-18tT for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 22:13:06 +0000
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4ecce8cff9aso872088f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 14:13:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797977579; x=1798582379; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=MffBfahixl9dYQ4A2O61u2iJqRLYcd4oAeI80JTc0uw=;
 b=SYI7vDKSmxgaFNN/88wX19IgeW3wTK1T5ZSWlAF1n9/khIdMwrOMDGMKOKISdBNH66
 3pENYrtD3ljdBBZbCT0oDXbWyvUunrrFoMQ015sbI8r9uWADLnDgsQl1PTgQqovyaodJ
 +2U72g0LPjdCbBbU6hidFkmu4F2aTlKbv+QV1a0qG0Zucu1lJNnslB352igfWlvJV3oo
 ADux99LgCwwweyMXChZit27hUW3XKvL4bsOoMtaf8xOdu62SoR+tWEAYCEMRYhDg7f7l
 MJmPdoiiU2Ru2L8/tGR0a4M7T6Wp6xWtAM/VGjyitG816dLSq1giCYjm/QvW+hX7lW28
 JXIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797977579; x=1798582379;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=MffBfahixl9dYQ4A2O61u2iJqRLYcd4oAeI80JTc0uw=;
 b=TQNP4JEWqJNgB+nZwj6SbwBN18WoaV2RDbbC4IM5HEg12xsg8jfCDB9Zmd8rvS8tFz
 BwNG8gK7Rwdo+nlPeGXZq8kTlc+aWC/X0maQ7c2KOha/ZIltupNNejx6FGhNkAzRt6YE
 l2wd0/eh+u6wDR1THCZxKDfN+HwX2C52CYOlYPDSHLR1KggXl4TV3ykz7Ztu5MRJOnJu
 kDxpOMW+jaNbuG4KOKlPpakmEParyjVwbfEpR/hYKHIXQPGYssXtIV3bgDZ05DILXX8r
 sdZD/bFXvWvq4ijYlIKCx3exGqSMSqkJL46AUN5DmGA12Gp0QO/TMyuUo7vQgf23MH/h
 t3WQ==
X-Gm-Message-State: AB4q+uHP+fRz+K0Gk7VXBG+D+XB3KoszzhZsFVlQwNQn2eYpMSrex/Ph
 X1SktvQOcrKNflb9I2nXl20L+Lld5PxoKe+jzoBhwIulUtIZYP/tsI14TuWQKIYwzc0tlecwXk2
 ex9fVC8txSPz/5cN/ez+95z/l4r4x4El0foUwMFll3dDVJCQJ82FHolWAxdXrG/J96qwm
X-Gm-Gg: AZFdTZeZH2L1oUYKl3sk9pImy4ROYGhUBIpyq8ktLSOcz+IA3TQQxG+fyghqxRaMtfQ
 G9EmBcJVeCVC8lat63647FZbxr5LfQYb4CsLvO3zsYZYDVRfCmdmcE2LHIXY842MdCZiI4VyFNB
 xrkB/soeqSJEtD5hgCzEo7HJYfJe+LhrSncjXE1OXXj0L8DvXJ/+d9ZMuw50vQQyqzMla9TmNZZ
 gWbutpp2nJcYQUsBy7NXSu/qtkU09pLm+t4YBZJI0EIsLBScOUtfpXnPQUT2OdevIgxzQvzdAiD
 SXawZjgPHiSKsgDcDV3W45ACW5Yc6WqhxIPWXEvZgnrw3vjBPNzWKSSGDRfdBKyaoBndvelH7Lc
 6jLAzoAkaWT/9ymAy5nj4zEStNzfapOWERb3ByYKXlW60i70dMxC4BaTAnSUYgMktwiW1uJYkl1
 asQxC9CKYvgJf++MLBrypDXC51r1ozfB/CznAA9BND4vdvqlmvPsry3pGjmnAnTH/kiqk4vUyY0
 +iZL0ajE7+h7hQpvelgkJY8lj2OlOpsHmACWlLsZ/iD4IeRJoQD1/pwX2lZRG+NOJG9xElG4Ydw
 DoID/lEgV+yW3F/6I2MT6zz8c2eLS39HYe2YBTtvXNCH4/2SeLqcX2JRpBJl6dNBx6uJbHda+Yo
 CTdBVSPQsOO95OtQTxnsRRFphA77+6P8T2Qjdig7RerTml79holo7AZ2EXF2ko/lw3dOyy2a07Z
 blilSWLzRa3x0Ky00xz+YNVoEAjNlXN6TgDq++Tw==
X-Received: by 2002:a05:6000:250e:b0:4dd:1803:25e7 with SMTP id
 ffacd0b85a97d-4f00dbfdb24mr5971570f8f.19.1797977578607; 
 Tue, 22 Dec 2026 14:12:58 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f13c5eb94asm2404519f8f.43.2026.12.22.14.12.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 14:12:58 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 22:12:57 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ibb8797d9d09932c39ad3126f556b187095b4a56d
X-Gerrit-Change-Number: 2461
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2461?usp=email>
X-Gerrit-Commit: e23f3e248328ca385353cb8939e2536ea1a26f4a
In-Reply-To: <gerrit.1797888610000.Ibb8797d9d09932c39ad3126f556b187095b4a56d@gerrit.openvpn.net>
References: <gerrit.1797888610000.Ibb8797d9d09932c39ad3126f556b187095b4a56d@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3ODg4NjEwMDAwLkliYjg3OTdkOWQwOTkzMmMzOWFkMzEyNmY1NTZiMTg3MDk1YjRhNTZkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <fa33d5ad4906d775e2d51a9edf9060300d2810eb-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xg86T-000000001S3-18tT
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============3074763957960258030=="
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3074763957960258030==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="xEFG0myk+es="; charset=UTF-8

--xEFG0myk+es=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello Arne Schwabe, Frank Lichtenheld, 

I'd like you to reexamine a change=
=2E Please visit

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2461?usp=
=3Demail

to look at the new patch set (#2)=2E

The following approvals got=
 outdated and were removed:
Code-Review+2 by Frank Lichtenheld


Change sub=
ject: remove const from string_mod_const() return pointer
=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

remove const from string_mod=
_const() return pointer

For reasons unknown, string_mod_const() returned a=
 "const char *",
which gets in the way of secure_memzero()ing the memory af=
terwards
- and there is no function contract of any sort that says "this me=
mory
must not be overwritten", it's just gc_malloc()'ed=2E

Change-Id: Ibb8=
797d9d09932c39ad3126f556b187095b4a56d
Signed-off-by: Gert Doering <gert@gre=
enie=2Emuc=2Ede>
Acked-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerr=
it URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2461
Message-Id: <202612=
22135716=2E8917-1-gert@greenie=2Emuc=2Ede>
URL: https://lore=2Ekernel=2Eorg=
/openvpn-devel/20261222135716=2E8917-1-gert@greenie=2Emuc=2Ede
Signed-off-b=
y: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/buffer=2Ec
M sr=
c/openvpn/buffer=2Eh
2 files changed, 3 insertions(+), 3 deletions(-)


  g=
it pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/61/2461/2

=
diff --git a/src/openvpn/buffer=2Ec b/src/openvpn/buffer=2Ec
index 126de0c=
=2E=2E402c5ae 100644
--- a/src/openvpn/buffer=2Ec
+++ b/src/openvpn/buffer=
=2Ec
@@ -1068,7 +1068,7 @@
     return true;
 }
 
-const char *
+char *
 st=
ring_mod_const(const char *str, const unsigned int inclusive, const unsigne=
d int exclusive,
                  const char replace, struct gc_arena *gc)=

 {
diff --git a/src/openvpn/buffer=2Eh b/src/openvpn/buffer=2Eh
index 09ef=
677=2E=2E4664f0e 100644
--- a/src/openvpn/buffer=2Eh
+++ b/src/openvpn/buff=
er=2Eh
@@ -1787,8 +1787,8 @@
  *
  * @return The modified string with chara=
cters replaced within the specified range=2E
  */
-const char *string_mod_c=
onst(const char *str, const unsigned int inclusive,
-                      =
       const unsigned int exclusive, const char replace, struct gc_arena *g=
c);
+char *string_mod_const(const char *str, const unsigned int inclusive,
=
+                       const unsigned int exclusive, const char replace, s=
truct gc_arena *gc);
 /**@}*/
 
 /**

-- 
To view, visit https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2461?usp=3Demail
To unsubscribe, or for help writi=
ng mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail
=

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: mas=
ter
Gerrit-Change-Id: Ibb8797d9d09932c39ad3126f556b187095b4a56d
Gerrit-Chan=
ge-Number: 2461
Gerrit-PatchSet: 2
Gerrit-Owner: Gert Doering <gert@greenie=
=2Emuc=2Ede>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Ger=
rit-Reviewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-CC: openvp=
n-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--xEFG0myk+es=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #2</strong> to this change=2E</p><p><a href=3D"https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2461?usp=3Demail">View Change</a></p>=
<p>The following approvals got outdated and were removed:
Code-Review+2 by =
Frank Lichtenheld</p><pre class=3D"blocks" style=3D"font-family: monospace,=
monospace; white-space: pre-wrap;">remove const from string_mod_const() ret=
urn pointer<br><br>For reasons unknown, string_mod_const() returned a &quot=
;const char *&quot;,<br>which gets in the way of secure_memzero()ing the me=
mory afterwards<br>- and there is no function contract of any sort that say=
s &quot;this memory<br>must not be overwritten&quot;, it&#39;s just gc_mall=
oc()&#39;ed=2E<br><br>Change-Id: Ibb8797d9d09932c39ad3126f556b187095b4a56d<=
br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>Acked-by:=
 Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>Gerrit URL: https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2461<br>Message-Id: &lt;20261222135716=2E=
8917-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://lore=2Ekernel=2Eorg/open=
vpn-devel/20261222135716=2E8917-1-gert@greenie=2Emuc=2Ede<br>Signed-off-by:=
 Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/buffe=
r=2Ec<br>M src/openvpn/buffer=2Eh<br>2 files changed, 3 insertions(+), 3 de=
letions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospa=
ce,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet=
:29418/openvpn refs/changes/61/2461/2</pre><pre style=3D"font-family: monos=
pace,monospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/buff=
er=2Ec b/src/openvpn/buffer=2Ec</span><br><span>index 126de0c=2E=2E402c5ae =
100644</span><br><span>--- a/src/openvpn/buffer=2Ec</span><br><span>+++ b/s=
rc/openvpn/buffer=2Ec</span><br><span>@@ -1068,7 +1068,7 @@</span><br><span=
>     return true;</span><br><span> }</span><br><span> </span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-const char *</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+char *</span><br><span> string_mod_const(const c=
har *str, const unsigned int inclusive, const unsigned int exclusive,</span=
><br><span>                  const char replace, struct gc_arena *gc)</span=
><br><span> {</span><br><span>diff --git a/src/openvpn/buffer=2Eh b/src/ope=
nvpn/buffer=2Eh</span><br><span>index 09ef677=2E=2E4664f0e 100644</span><br=
><span>--- a/src/openvpn/buffer=2Eh</span><br><span>+++ b/src/openvpn/buffe=
r=2Eh</span><br><span>@@ -1787,8 +1787,8 @@</span><br><span>  *</span><br><=
span>  * @return The modified string with characters replaced within the sp=
ecified range=2E</span><br><span>  */</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-const char *string_mod_const(const char *str, const unsigne=
d int inclusive,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
                        const unsigned int exclusive, const char replace, s=
truct gc_arena *gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+char *string_mod_const(const char *str, const unsigned int inclusive,</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+                       c=
onst unsigned int exclusive, const char replace, struct gc_arena *gc);</spa=
n><br><span> /**@}*/</span><br><span> </span><br><span> /**</span><br></pre=
><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/24=
61?usp=3Demail">change 2461</a>=2E To unsubscribe, or for help writing mail=
 filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dem=
ail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/Emai=
lMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eor=
g/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2461?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Cha=
nge"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newpat=
chset </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<d=
iv style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Id: Ibb8797d9d09932c39ad3126f556b187095b4a56d </div=
>
<div style=3D"display:none"> Gerrit-Change-Number: 2461 </div>
<div style=
=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> G=
errit-Owner: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Licht=
enheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> =
Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </=
div>

</body></html>
--xEFG0myk+es=--


--===============3074763957960258030==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3074763957960258030==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3074763957960258030==--

