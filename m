Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86CB7606A32C
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 11:53:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=jUkgDLXk;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=cHbqYxN7;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=bwHHe9j3;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=M2MqORPn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Z+ZJ11kcWEcCs+WLAZCQjjIHZw3GfojcankOq9y/3Iw=; b=jUkgDLXkWKKKGVOEmWvIUBJxfo
	lPPPrD6b8Fp6fRM5l/oD1RHnO3qhzHldGwhfcWIpdapoufsCA/eBkFVkaPHyYt1V8248Rijyvgn1l
	0DyX+LXydawT4ly3MqAFzZQNH8WjpZTVzsVSA09tfOqjdSu116ElAR0YWbpjJNVnN2lE=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd4cl-000000002Os-3s39;
	Mon, 14 Dec 2026 11:53:47 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xd4cS-000000002Nf-2C5j
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 11:53:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=G1k2JqoyeaqxGacONpgHNLycwv70GxJOW3JMg5z8dDE=; b=cHbqYxN7OI2OVfobO2N4zHIEsR
 xw76ppfIkVMg1ht5L8nPLHFFsDS6bqRcucgi6VrdQlWnjt4RZTQYIg8x8RZXIu3VJkOJWSJ7jvM/C
 Yz/Pi/6Pg+ZVu4HJfT24soM7uACmYHTNJ/huQKZs81j+/EiynO1Qj8N7ubW17o8zbHHU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=G1k2JqoyeaqxGacONpgHNLycwv70GxJOW3JMg5z8dDE=; b=bwHHe9j3ywITzsL3I5pfdP2rvo
 Ag/htQB5tSIr5oS52yj3R2Go+rqUrI+lBgWbeN2NVCGJO2GLOcAg1sRCqnuQcICD+4uQf/g+Pfr75
 4pHJYT3QcUKLdHfBw3RKwfPqe6Fy/vwo+TQjNBeLbaZANFwukErCMW0wGJ6FhydEIMOE=;
Received: from mail-wm1-f48.google.com ([209.85.128.48])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xd4cR-000000007Nm-3PNs for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 11:53:28 +0000
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bc28257948so31053055e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 03:53:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797249201; x=1797854001; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=G1k2JqoyeaqxGacONpgHNLycwv70GxJOW3JMg5z8dDE=;
 b=M2MqORPn4TzWb2CE/pGu+mbKvHkzfA/k7Nwodx4fAC2l8YHgypx2MiykWcPRB/OduS
 zSDHTaWqVi2sWl9EqmCUgYyhZmam/W8HFKD+OpRCRkmkLHF90Q5b0ZKU+J9QWjOi3y8V
 1aWjYTBVc/56/capG/KgykBqe4U6qlTb0m3DpP1wMrWv1LVDgsOrkr6AXFN2tkeij8OJ
 shCqobYC3PS56HRZWiAbMozcSzpGEELZ7JVqj87XMRAYqoyVvfqd4kZPLMfUibQ7TNnp
 3tfLaTQdoNLA9YNpNMS2dvChQnZhOjw0xMLZNmVEd8D/PKrNl+DPWeq05FrEWleFYT+K
 ZecA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797249201; x=1797854001;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=G1k2JqoyeaqxGacONpgHNLycwv70GxJOW3JMg5z8dDE=;
 b=jZErqGVd+kRqAvK6Y0gK0RKLQBPgfK/wgFKTwJXb/LcRD4ZPP6o08wTTFJ7ijK8GYg
 O1tV38xFTznLFDMVXee3XS9Ou/gcj4OF9asaEPy9CpbSpLjtlQyjn9kFYYoY1YgUlGY5
 gaOi+VuILtw+AwdVx9BG7f0UOA5sNDDDIYeG7fD1jwFsc5illUhb4G2riqZIYvtwDp1Y
 bHfSBIFRuGDDcu7BgIpVscJ00C3cXC17hcL76h5gy4GA4MTsxo+E0K53qwSh2Qm3FryM
 9Cg6/1l/O44/W3tMsEeOdGq+WEyS16yYsy+5HgqXfdy8KuTDck72N2jszathe8t/UkLw
 otmg==
X-Forwarded-Encrypted: i=1;
 AL+hErHtXBLDJmGzpACN15w3wW2WNQlQmw58/WNOEk9ZOh3jQ5TPk27aYZwXDd23uJ1fXbpSSoZVUf1tNlwb+z3j@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/ATGHuNvRK82guuq7NiKzZBs1C15qzBSO8E3+4rzm6en4bFsvl
 BbqL45E7DLuc91gepD1oaO+0qxErlxlNjKl72hIzHS/EP9R9MokmkJSVE5HbhsQ0fTDsnrdnWOD
 Ew9CUDpuMzayIqQtUnT+QrPKmlitFMPHQx6WN9Z/1ck276V/XCp4viwFAyJlYnaf7fkFQvZXpHl
 U5F2tI3A==
X-Gm-Gg: AZFdTZeh+zXZaiGr2AqHVI5weawZciV3cPHsL/B1DSI7NigPolGDJsCoaxRQB78SURE
 fDTTWq8UwuuThoDtIxUOaUzJS1FOSdsldtOy9QJUnHFhOniWuctTtFyG8pozLQtnWo7yXmOa0DI
 f/zKC4p8Ru9ZpbHBEC8tF+oIwHwTwfV7SveFg39QETCgRVb9cOqIiAo12Uc5QcEQxWpij7gWF9W
 CLFMQEOWWcNwEngkViRseLcsmT+UJiMmlWw+e/wG9QoZaH7OyqxsGQH7mXzjonYt4MGPBO8HBS8
 Ua/KxmAxCTCIxpDqSc283rK9OrTxtp2AjlKl4V8PG1PAKycMKbA3ZIo+vxvsWqbmH7hsHcqHZfi
 RPnLjIUi/RKu6Mcdzm/bPyOlC6IwVdMFWo1psx2ggRtes3A6YWDiY6fV10/Z97vQfcvp4F1EySO
 EuG/y8/rxJYOCNEfEO+QU9g5EJ43iw4clndpdWe/GCmKaXNNOxyZadoEJr39IXG7oZQkWJfv2cv
 IS2OGGUkuWTDWwJDkBEVeNjxFIZJb4feSBVUmqzQ/a8a7JTV13dyIoBDe9rAeXevu7qFgIVqPef
 0Z/2SvyRQoedyFSyFMeCJJn3r61jYxOBTG7YB7Yp5z12SADofkVh+TEJku0HIzSg19UHqJ6ABRl
 3GU06CZIpEnPlkXZe3OdXgpvSXRMhiyw2J02LtolKwh7255W8auwIRMWy8XKiVCUY6RggxwN04U
 pklkm5ADSyjuUNkXgDB/ZEf2BUiwwT+wtLqgrWng==
X-Received: by 2002:a05:600c:4ece:b0:4bb:be79:2d with SMTP id
 5b1f17b1804b1-4bc34d4ee9dmr126284195e9.12.1797249201033; 
 Mon, 14 Dec 2026 03:53:21 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a70e0a7sm273110415e9.1.2026.12.14.03.53.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 03:53:20 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 11:53:20 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I3d75dd5bb79eb2b76c9a14520be6deffe311e1f5
X-Gerrit-Change-Number: 2400
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2400?usp=email>
X-Gerrit-Commit: d00832d50912ee0b275ff1f880ca7c8580ad8c09
In-Reply-To: <gerrit.1796285169000.I3d75dd5bb79eb2b76c9a14520be6deffe311e1f5@gerrit.openvpn.net>
References: <gerrit.1796285169000.I3d75dd5bb79eb2b76c9a14520be6deffe311e1f5@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2Mjg1MTY5MDAwLkkzZDc1ZGQ1YmI3OWViMmI3NmM5YTE0NTIwYmU2ZGVmZmUzMTFlMWY1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <08c068a27b1ce5635314b140a69efbad06a56960-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xd4cR-000000007Nm-3PNs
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============4956704227806660059=="
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4956704227806660059==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="p4CCgzOBLwc="; charset=UTF-8

--p4CCgzOBLwc=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2400?usp=3Demail )

Change subject: crypto_mbedtls: don't crash=
 in the TLS 1=2E0 PRF without MD5 or SHA1
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E

crypto_mbedtls: don't crash in the TLS 1=2E0 P=
RF without MD5 or SHA1

md_info_table only has the MD5 and SHA1 entries if =
the crypto library
was built with them=2E Without them md_get() returns NUL=
L, and the PRF
check that options_process_mutate_prf() runs at startup cras=
hed in
tls1_P_hash()=2E

Return false instead, so OpenVPN falls back to the=
 existing "PRF not
supported" handling=2E

Change-Id: I3d75dd5bb79eb2b76c9a=
14520be6deffe311e1f5
Signed-off-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>=

Acked-by: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit URL: https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2400
Message-Id: <20261214102434=2E29336-1-ge=
rt@greenie=2Emuc=2Ede>
URL: https://www=2Email-archive=2Ecom/openvpn-devel@=
lists=2Esourceforge=2Enet/msg42665=2Ehtml
Signed-off-by: Gert Doering <gert=
@greenie=2Emuc=2Ede>
---
M src/openvpn/crypto_mbedtls=2Ec
1 file changed, 2=
 insertions(+), 1 deletion(-)




diff --git a/src/openvpn/crypto_mbedtls=
=2Ec b/src/openvpn/crypto_mbedtls=2Ec
index 58c1fd2=2E=2E0a645d6 100644
---=
 a/src/openvpn/crypto_mbedtls=2Ec
+++ b/src/openvpn/crypto_mbedtls=2Ec
@@ -=
926,7 +926,8 @@
     const md_info_t *md5 =3D md_get("MD5");
     const md_=
info_t *sha1 =3D md_get("SHA1");
 
-    if (label_len > (size_t)INT_MAX)
+ =
   /* NULL if the crypto library was built without MD5 or SHA1 */
+    if (=
!md5 || !sha1 || label_len > (size_t)INT_MAX)
     {
         return false;=

     }

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2400=
?usp=3Demail
To unsubscribe, or for help writing mail filters, visit https:=
//gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: merged
G=
errit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I3d75dd5bb79=
eb2b76c9a14520be6deffe311e1f5
Gerrit-Change-Number: 2400
Gerrit-PatchSet: 2=

Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer=
: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <=
gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Eso=
urceforge=2Enet>

--p4CCgzOBLwc=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2400?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">crypto_mbedtls: don&#39;t crash in=
 the TLS 1=2E0 PRF without MD5 or SHA1<br><br>md_info_table only has the MD=
5 and SHA1 entries if the crypto library<br>was built with them=2E Without =
them md_get() returns NULL, and the PRF<br>check that options_process_mutat=
e_prf() runs at startup crashed in<br>tls1_P_hash()=2E<br><br>Return false =
instead, so OpenVPN falls back to the existing &quot;PRF not<br>supported&q=
uot; handling=2E<br><br>Change-Id: I3d75dd5bb79eb2b76c9a14520be6deffe311e1f=
5<br>Signed-off-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Acked-=
by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>Gerrit URL: https://ger=
rit=2Eopenvpn=2Enet/c/openvpn/+/2400<br>Message-Id: &lt;20261214102434=2E29=
336-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/=
openvpn-devel@lists=2Esourceforge=2Enet/msg42665=2Ehtml<br>Signed-off-by: G=
ert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/crypto_=
mbedtls=2Ec<br>1 file changed, 2 insertions(+), 1 deletion(-)<br><br></pre>=

<pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><s=
pan>diff --git a/src/openvpn/crypto_mbedtls=2Ec b/src/openvpn/crypto_mbedtl=
s=2Ec</span><br><span>index 58c1fd2=2E=2E0a645d6 100644</span><br><span>---=
 a/src/openvpn/crypto_mbedtls=2Ec</span><br><span>+++ b/src/openvpn/crypto_=
mbedtls=2Ec</span><br><span>@@ -926,7 +926,8 @@</span><br><span>     const =
md_info_t *md5 =3D md_get(&quot;MD5&quot;);</span><br><span>     const md_i=
nfo_t *sha1 =3D md_get(&quot;SHA1&quot;);</span><br><span> </span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-    if (label_len &gt; (size_t)INT_MA=
X)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* NULL if th=
e crypto library was built without MD5 or SHA1 */</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    if (!md5 || !sha1 || label_len &gt; (size=
_t)INT_MAX)</span><br><span>     {</span><br><span>         return false;</=
span><br><span>     }</span><br></pre><p>To view, visit <a href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2400?usp=3Demail">change 2400</a>=2E To =
unsubscribe, or for help writing mail filters, visit <a href=3D"https://ger=
rit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope=
 itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"a=
ction" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2400?usp=3Demail"/><meta =
itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"disp=
lay:none"> Gerrit-MessageType: merged </div>
<div style=3D"display:none"> G=
errit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: m=
aster </div>
<div style=3D"display:none"> Gerrit-Change-Id: I3d75dd5bb79eb2=
b76c9a14520be6deffe311e1f5 </div>
<div style=3D"display:none"> Gerrit-Chang=
e-Number: 2400 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div=
>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razva=
nc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: A=
rne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display=
:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div=
>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@l=
ists=2Esourceforge=2Enet&gt; </div>

</body></html>
--p4CCgzOBLwc=--


--===============4956704227806660059==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4956704227806660059==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4956704227806660059==--

