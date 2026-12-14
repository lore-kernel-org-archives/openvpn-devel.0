Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAE47606A31D
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 11:53:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=G9Y66evd;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=YPd4M+ca;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=j11hCudu;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=IhHOsZom
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cRrY/7jUubalmAbs6o56egM8uR5WE8gx6dcKU0qgSUg=; b=G9Y66evdh3oSOl86Zmyalt5pGu
	7TUOYU0xsS7/93GGnDUjK+hYXEz+ct0kJhm8DEX3kxSbgxVf0/GIvxQ70PMW3a89QRc0KvgSZ7u7i
	VGCLjlxbwL+EPo/rbTsEHHjR+ESoH6ing40n/z8U/RZZJZvQXj2Lg9ncwB8Zs5OH9laA=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd4cs-000000005xO-2n4v;
	Mon, 14 Dec 2026 11:53:54 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xd4cV-000000005x4-33zg
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 11:53:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=7fV232iZLTKjwn5Xikphkq6R/g1I33yq4E0xD1enMgo=; b=YPd4M+caUoT/dyfWDW9QFsznxe
 dnhSB6iU4r+laqbXCZq2dkh5545dH50Rfqvy6XVETBK+KKTwQJ4OZ5raa78zAXS0JbSxfbeyIXLws
 IEVPTgpQjsVFPqr3g7Iz8AX8SbL/YeSOPWdXleU0V4xztBFH/n+bYlDX7PWZScpp/sRw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=7fV232iZLTKjwn5Xikphkq6R/g1I33yq4E0xD1enMgo=; b=j11hCudu2HR3WEb502/Uw1s+rq
 a78t13p12BVzA4riLfw2RaIL74As0Zr6ekCVHX9P7w+g3wGulRnxO3CbohNOjJZQuXxKai1+7uf74
 i/Ttal4NC5MpFXqNx0O46xuYcd2uZ+JfISaoAkNi02qulVDMiBKkVmSjrVrZzp6Zt4zI=;
Received: from mail-wr1-f42.google.com ([209.85.221.42])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xd4cR-0000000055i-0GlZ for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 11:53:28 +0000
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4a42b34e930so2389905f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 03:53:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797249200; x=1797854000; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=7fV232iZLTKjwn5Xikphkq6R/g1I33yq4E0xD1enMgo=;
 b=IhHOsZomLdld9O6BDHE3KqIOoHdqq7LFAxAPq42dGGwlfg8PUzjsQk5Stb0WJ6LsQB
 aPDRAeC7SyJJod572GzJ9zGD+XNi4cTgI92DUWyIbGZoc5AYnPJ6A+RbRDQLiGLs93Z6
 Q+JT4hMzUTM1xenYumMFuAzcJT7coJ0vYnIbvU/KiRPSJoQYVJ2/JAS9iM2D8glcogGH
 fgFdBZrJReBBrQ3BMB8gKOwDVwaWYSSzBV0bwOQqclbD+PjxNFBsQya+dhjjE7159h8X
 lI5555qrkYaxiJME9qrDYgwC61W5wlvmX+LDsJ9tzKCM8FZqiMrMKer2RNTh5KkoKgsW
 0fYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797249200; x=1797854000;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=7fV232iZLTKjwn5Xikphkq6R/g1I33yq4E0xD1enMgo=;
 b=GhzCs84K2LcBh/A04FMxgoTHGDMW+j+gAfR1hy9/wPCHMfA81C+rRqE5dG5xg5tTyk
 Fh3Lzr9+FMjE2BeOe8X1rWpBhqSrl+NS1HV2Ny6izKPVvdcoSGgXUK2jEj0taM6+45Ss
 t93PzM9GEMZp6/H7QfBGdUVHFhO97Mb5tRq+TXr4wafYZXaArnzmF/VAhXPputlzcGeb
 pMrZoqvF7jBl3BgxLyxjqFC5eUNGdRXYmU7TZblxRpTY8VYTILGOVu7/XgpKOLcO9SkG
 fa8yOa53KpgCV/OUMGdTziCialYK94KL2Azx9bYSrl4NcMmKbygzPnyHQUzwqSncDoFd
 1kxA==
X-Gm-Message-State: AB4q+uEZIQd25ua7aFFOap8MKFYP/rvFwWJhX8xC7HVvFhZgH7XK8R6/
 4F+8Cm8cjuB5SLJVN/4qezQ17WahC+fK+SuzyCQL2qNS/rdvYOp/HZNZ1YwuP6VtyVvLNENembW
 CtCKQ+/f09gL4/HgB8io8hz/gDSBpd+vs+IL0DLHCliYbArHo7akzOh+lklf8t63junmn
X-Gm-Gg: AZFdTZeu5RJ4M5lI/eDpxiy9TGFVGG6ks/bfz+jPa6jT3YjD3yGVgMaXXKcASXchTVc
 fq82EPVVAhSKcr0eL5p5kTBpsXqnp3shyB9VVadwLV/w6JOFyrw61po3y2cCgyfruR+oL22CWDj
 wD5YzfWNVhCIJWjBASeeevxSyH2W3pt92jGfW4PSW1jj+CfRgs2KIFGXFkDy75ON+QDyvoFIpg4
 y7fwjA/zhGVvXOcCzvA2d5xQKZ1RNW/wZwocKwLE5MSPwEPuztxqW2DK7vnU0hP1IK6fnNRuanM
 /5xVzeFmbR5Awmb+w0Bzht63MV7zQpnikAO3MlvEjpBz9hwBHuJZcmAA0vk/rk903NHhVxmlXr9
 DsqBhnG9qHXxLismvf1LK9q5XduPC0xa8ES3l/XXEFAeJ2sldMN/TgOU0inE7c0396tvAlgEm5t
 MG0XMuC24FX2kSCVhDuZRLpR6S02iIEdpV30ja33tlsON6ff1Xf9BWVU0EzT7VfiETiOHeAZ6XH
 hDpGXeJ9hJX12ORr9L3laknOcriDwekDi/aAkYmrn5S0zviaTXlwFf8zg2q9Fs6vYue7yihtPeZ
 95cKVyYXYDGIqWuhiCuvm7eXo0tshp0k9pDn0VrAROZGhimoBdrTzONxUu1prx2+tCNsD4wQY+e
 2K1tGwrVhCgrcP/PCVETuSmkVVHNz+meT9mtpCCr/uEMpeVdLi9V+sgDeZSIHM2Sj8NhPL7hKUo
 9nuhqd4o8Am1DLE1G9qHnIYPKrDkVkfsx8zNcxwx6l6ygMS5DQUuImOCg5P+E=
X-Received: by 2002:a05:6000:288f:b0:4b7:8363:682 with SMTP id
 ffacd0b85a97d-4e4e54927e2mr11588930f8f.16.1797249200204; 
 Mon, 14 Dec 2026 03:53:20 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c6d982csm9859152f8f.31.2026.12.14.03.53.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 03:53:19 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 11:53:18 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I3d75dd5bb79eb2b76c9a14520be6deffe311e1f5
X-Gerrit-Change-Number: 2400
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2400?usp=email>
X-Gerrit-Commit: d00832d50912ee0b275ff1f880ca7c8580ad8c09
In-Reply-To: <gerrit.1796285169000.I3d75dd5bb79eb2b76c9a14520be6deffe311e1f5@gerrit.openvpn.net>
References: <gerrit.1796285169000.I3d75dd5bb79eb2b76c9a14520be6deffe311e1f5@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2Mjg1MTY5MDAwLkkzZDc1ZGQ1YmI3OWViMmI3NmM5YTE0NTIwYmU2ZGVmZmUzMTFlMWY1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <08c068a27b1ce5635314b140a69efbad06a56960-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xd4cR-0000000055i-0GlZ
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: crypto_mbedtls:
 don't crash in the TLS 1.0 PRF without MD5 or SHA1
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
 openvpn-devel@lists.sourceforge.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============1673134118477512348=="
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1673134118477512348==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="QWy2ZH0I2RE="; charset=UTF-8

--QWy2ZH0I2RE=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#2) to the change originally cre=
ated by R=C4=83zvan Cojocaru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2400?usp=3Demail )

The following approvals got outdated and were removed=
:
Code-Review+2 by Gert Doering


Change subject: crypto_mbedtls: don't cra=
sh in the TLS 1=2E0 PRF without MD5 or SHA1
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

crypto_mbedtls: don't crash in the TLS 1=2E=
0 PRF without MD5 or SHA1

md_info_table only has the MD5 and SHA1 entries =
if the crypto library
was built with them=2E Without them md_get() returns =
NULL, and the PRF
check that options_process_mutate_prf() runs at startup c=
rashed in
tls1_P_hash()=2E

Return false instead, so OpenVPN falls back to =
the existing "PRF not
supported" handling=2E

Change-Id: I3d75dd5bb79eb2b76=
c9a14520be6deffe311e1f5
Signed-off-by: Razvan Cojocaru <razvanc@mailbox=2Eo=
rg>
Acked-by: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit URL: https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/2400
Message-Id: <20261214102434=2E29336-1=
-gert@greenie=2Emuc=2Ede>
URL: https://www=2Email-archive=2Ecom/openvpn-dev=
el@lists=2Esourceforge=2Enet/msg42665=2Ehtml
Signed-off-by: Gert Doering <g=
ert@greenie=2Emuc=2Ede>
---
M src/openvpn/crypto_mbedtls=2Ec
1 file changed=
, 2 insertions(+), 1 deletion(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:=
29418/openvpn refs/changes/00/2400/2

diff --git a/src/openvpn/crypto_mbedt=
ls=2Ec b/src/openvpn/crypto_mbedtls=2Ec
index 58c1fd2=2E=2E0a645d6 100644
-=
-- a/src/openvpn/crypto_mbedtls=2Ec
+++ b/src/openvpn/crypto_mbedtls=2Ec
@@=
 -926,7 +926,8 @@
     const md_info_t *md5 =3D md_get("MD5");
     const m=
d_info_t *sha1 =3D md_get("SHA1");
 
-    if (label_len > (size_t)INT_MAX)
=
+    /* NULL if the crypto library was built without MD5 or SHA1 */
+    if=
 (!md5 || !sha1 || label_len > (size_t)INT_MAX)
     {
         return fals=
e;
     }

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/24=
00?usp=3Demail
To unsubscribe, or for help writing mail filters, visit http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpat=
chset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I3d75=
dd5bb79eb2b76c9a14520be6deffe311e1f5
Gerrit-Change-Number: 2400
Gerrit-Patc=
hSet: 2
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-R=
eviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Do=
ering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-devel@lis=
ts=2Esourceforge=2Enet>

--QWy2ZH0I2RE=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #2</strong> to the change originally created by R=C4=
=83zvan Cojocaru=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2400?usp=3Demail">View Change</a></p><p>The following approvals got ou=
tdated and were removed:
Code-Review+2 by Gert Doering</p><pre class=3D"blo=
cks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">cry=
pto_mbedtls: don&#39;t crash in the TLS 1=2E0 PRF without MD5 or SHA1<br><b=
r>md_info_table only has the MD5 and SHA1 entries if the crypto library<br>=
was built with them=2E Without them md_get() returns NULL, and the PRF<br>c=
heck that options_process_mutate_prf() runs at startup crashed in<br>tls1_P=
_hash()=2E<br><br>Return false instead, so OpenVPN falls back to the existi=
ng &quot;PRF not<br>supported&quot; handling=2E<br><br>Change-Id: I3d75dd5b=
b79eb2b76c9a14520be6deffe311e1f5<br>Signed-off-by: Razvan Cojocaru &lt;razv=
anc@mailbox=2Eorg&gt;<br>Acked-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede=
&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2400<br>Mess=
age-Id: &lt;20261214102434=2E29336-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: ht=
tps://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg4=
2665=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<=
br>---<br>M src/openvpn/crypto_mbedtls=2Ec<br>1 file changed, 2 insertions(=
+), 1 deletion(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: =
monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvp=
n=2Enet:29418/openvpn refs/changes/00/2400/2</pre><pre style=3D"font-family=
: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/src/openv=
pn/crypto_mbedtls=2Ec b/src/openvpn/crypto_mbedtls=2Ec</span><br><span>inde=
x 58c1fd2=2E=2E0a645d6 100644</span><br><span>--- a/src/openvpn/crypto_mbed=
tls=2Ec</span><br><span>+++ b/src/openvpn/crypto_mbedtls=2Ec</span><br><spa=
n>@@ -926,7 +926,8 @@</span><br><span>     const md_info_t *md5 =3D md_get(=
&quot;MD5&quot;);</span><br><span>     const md_info_t *sha1 =3D md_get(&qu=
ot;SHA1&quot;);</span><br><span> </span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-    if (label_len &gt; (size_t)INT_MAX)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    /* NULL if the crypto library was bui=
lt without MD5 or SHA1 */</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    if (!md5 || !sha1 || label_len &gt; (size_t)INT_MAX)</span><br><s=
pan>     {</span><br><span>         return false;</span><br><span>     }</s=
pan><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2400?usp=3Demail">change 2400</a>=2E To unsubscribe, or for help=
 writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/sett=
ings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://sche=
ma=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http:=
//schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2400?usp=3Demail"/><meta itemprop=3D"name" conten=
t=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Messag=
eType: newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: open=
vpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Id: I3d75dd5bb79eb2b76c9a14520be6deffe=
311e1f5 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2400 </di=
v>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"dis=
play:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt=
; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arn=
e-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Revi=
ewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"dis=
play:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>

</body></html>
--QWy2ZH0I2RE=--


--===============1673134118477512348==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1673134118477512348==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1673134118477512348==--

