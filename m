Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16AA9606A31F
	for <openvpn-devel@archiver.kernel.org>; Sun,  6 Dec 2026 19:04:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=eujZYOeZ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Weq6SexO;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Z5Qllc7n;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=ASDczhk2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=2jLIVKNv6B9NQPKqVWfYACmQZFKavE27LQKyKQcLoB0=; b=eujZYOeZZr3KovXIraPhMqJ2ne
	h94Kfu0zR8LgjRjV7/uYskM2Cgi9xBZ7LZiXEJt+TLQqnxsB/wZf+WKEBVYvKAIWGXffWLBdEDWXk
	Z8i/9pGWq+OztNiwFR5gLoHl8WgLB3xtajh4irm9M9ddQxhkP1XpHTXg7zsTNEN1JPxY=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaHXV-0000000011W-1Mj4;
	Sun, 06 Dec 2026 19:04:49 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xaHXT-0000000011I-1ibr
 for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 19:04:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=fZYr28KXR1mBCh3yPUu/3TbXyG0NwAl2Pl1nixopDf8=; b=Weq6SexOAV5GosL25Lgx5N/+PD
 Ti2LqaEkAaSktUFqECVKg6HMb7H8z0YII5J5PV/0qXY3v4ucDGq3jwdGwlAhK2JBHxTWcSSZnWmU0
 fCm49udMjaQuHNhzLr++cTAKOW+pyrl1LMCbZONPH6I2gnXByAjz4gmW2LT6Og+ChDEI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=fZYr28KXR1mBCh3yPUu/3TbXyG0NwAl2Pl1nixopDf8=; b=Z5Qllc7nkzPy5ZX5N5gusqxBv5
 D/XMPWTZp4fQ2xLnOVCk+Y7qzEdIofku8FsZh/wlX0G3DDpOivBsdZ3sb39cLbxhDz2oEunvbgjYx
 QclDtGY5xSOwO0g4ThJwKQHln07jaqKJd0QwRPSPuAnlHxR+q4M92wMJoIpsvJ4Lx0Ns=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaHXS-000000004l8-1hAm for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 19:04:47 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so15594425e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 06 Dec 2026 11:04:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796583880; x=1797188680; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=fZYr28KXR1mBCh3yPUu/3TbXyG0NwAl2Pl1nixopDf8=;
 b=ASDczhk2ykJJKjf/XZSKz8Q89G61dZTWniGKALuWVKJrdt30ns97+WWQXyPMzxsdvL
 lyJFUt66UeC09ahiRllVBg7E7NR31zxw4PgNUL989EJOxovEw093csrc2kvf6P4ZRELC
 ZJ4nwOx4RbRjAZcvNxcaA/75o/kkbjdI2jLRnDbwANEdKQlDkCUab+5blzh8df+sjI48
 ha3zCcp8/8P4pMdROdVSdPHubI+yEOPEWDvH+Vm3nJ3OBTECqPcDwxTzILu1967gPvPj
 T9fH4v+MqC5U6QuqR27j5/Iy8g3uZZHb3LBjgDmp4npTqKXiY/IByOqIGc9IAzZqgaq4
 jqhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796583880; x=1797188680;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fZYr28KXR1mBCh3yPUu/3TbXyG0NwAl2Pl1nixopDf8=;
 b=C28VtDrsQr5RqtHLpGjLn82w5H/wqg162abAsUenNNTHTuO++bcKKjlpBcxJclBbJS
 YkpEdh0ZLUQA6LFtnIsmgKZWeKSc1QIP2TRhESu9ym1sEbq2hOj2XKA9Fxp/K7rhxBQZ
 KF1WF6O50E4KVA02YQ7W4T4qmeeAgSM1MFqLdYIfnwv3knRtqJ/zUG1v8QrBsgRN5LAN
 BlfG6MUekn74Lsh97rOcj5IX2DystrRxuFuP13LZI2Bte8zoRHZRRb5N5dlieujMEQBH
 LZcmpAft8F9vPA2HxzOYAs0ZccTxvh0HRWEy0avCqyaHvV4VyajEIqLGUajARP9DO5xM
 yw6Q==
X-Gm-Message-State: APuU4Z/eDttcHz9uGEfbUuNORJZ17kxc2tLf8Gn9E5GllHFJD7DqKUZB
 tn65TjQvHCfX08GO6WvpSL5ILzs6f752iE6nE8bO2G400tQSDmEk4xvHGTtoruy5gpedCRWpeM3
 kHosHMB2glqpZbzXjpOPtnt66Kc+1Ye70FMD2eMmA0/7s4I51sH3TxHbNcppCN6LeebKT
X-Gm-Gg: AZFdTZd1H+ZpCSWAwgQ7QY5ryrSV7PTOIstVDuDfSVuFH6S7MU9lqvJt0R7gKsjoPpR
 tVQMIvzr0JR8f83yb4cL4E9pctXjCHKR3Pn8W2TzANRBGHlKODbdDHFR3fX8rBnU/T5/YfZWGcv
 WSjTH2JTetG1VnDYHk5REf7Mh5/kaxgKr9EPRUYENJ5Wi1d8ooy5slL6H56+WGC3rSRKQtzrYse
 5DA2aErwnwpUeM/7wE8s0lYM+kAxl+xdRQPVL6aa3wlwfQoYnNxLIUyhU+VnfzmOzgu2pCV37Lk
 bJK3spUi7XyeIXCx+J+4ae6f1eUJ4Ld1pU9YT2VbTA/8KJmyHxGQVtilnGQvuCGv2DOMjEi0WqN
 BNPJDExPAW7ZopJmIAtk59lIlJE5pef6VK9ehRF+AdN6EtsaiohkIbfXwZLzcPqoFxjd5SEoiUv
 SKZyhnFHM6viT+GHf14vPkhkRIAOjxYCTgwD8t2mIMGjskgiEbeioAA/YJhPrC/TTlEkLVq7Tyo
 ofiwWcNIK9GbaLMXsC8wdHlL5lZ2FxUrkuLvwOwx91PtJrXMSd6eqXfu97rYDUNvMlDkezxo/q/
 I5sVk2niH8XYVRRuQ5KVh+k/6yv/jnSTLfW9IKKt3JiAoOyggqrr4ZszV0UAnmJyddqjvYwCOIC
 dqDMV5QKSGxOadUASFrn5f1XNbarBli4LIFxkjXLrwO2Upywc/Ha+klWcoom9l7hEqH1rEzWyOS
 b9zUGOg5VnG8QAbw==
X-Received: by 2002:a05:600c:8b5c:b0:4a3:59c9:a754 with SMTP id
 5b1f17b1804b1-4bbeb8ec1c6mr158387275e9.22.1796583879732; 
 Sun, 06 Dec 2026 11:04:39 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe003108asm309442975e9.1.2026.12.06.11.04.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 11:04:39 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 6 Dec 2026 19:04:39 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ie84c6ab01fa7a8b812b2c785b8f6bba1af2ecb45
X-Gerrit-Change-Number: 2412
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2412?usp=email>
X-Gerrit-Commit: 8162600d0bfd3b62f07345ef5bd12a9348e701c2
References: <gerrit.1796583877000.Ie84c6ab01fa7a8b812b2c785b8f6bba1af2ecb45@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2NTgzODc3MDAwLkllODRjNmFiMDFmYTdhOGI4MTJiMmM3ODViOGY2YmJhMWFmMmVjYjQ1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <072f1f474b7f06a8d1d777fef7e9d9ec74bf90a4-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xaHXS-000000004l8-1hAm
Subject: [Openvpn-devel] [XS] Change in openvpn[release/2.7]: auth-pam: fix
 build of searchandreplace() trailing text copy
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
 openvpn-devel@lists.sourceforge.net
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============2679022516144497636=="
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2679022516144497636==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="u+Jn7FLyafE="; charset=UTF-8

--u+Jn7FLyafE=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2412?usp=3Demail

to review the following change=2E
=


Change subject: auth-pam: fix build of searchandreplace() trailing text c=
opy
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

auth-pa=
m: fix build of searchandreplace() trailing text copy

The cherry-pick of a=
79fd623 used the master-only target pointer=2E Append
the trailing text wit=
h strcat() instead=2E

Change-Id: Ie84c6ab01fa7a8b812b2c785b8f6bba1af2ecb45=

Signed-off-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
---
M src/plugins/a=
uth-pam/utils=2Ec
1 file changed, 1 insertion(+), 1 deletion(-)



  git pu=
ll ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/12/2412/1

diff =
--git a/src/plugins/auth-pam/utils=2Ec b/src/plugins/auth-pam/utils=2Ec
ind=
ex 073f47d=2E=2Eb1e3df1 100644
--- a/src/plugins/auth-pam/utils=2Ec
+++ b/s=
rc/plugins/auth-pam/utils=2Ec
@@ -84,7 +84,7 @@
         searching =3D scra=
tch + strlen(searchfor);
         scratch =3D strstr(searching, searchfor);=

     }
-    memcpy(target, searching, strlen(searching));
+    strcat(temp=
, searching);
     return strdup(temp);
 }
 

-- 
To view, visit https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/2412?usp=3Demail
To unsubscribe, or for he=
lp writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail

Gerrit-MessageType: newchange
Gerrit-Project: openvpn
Gerrit-Bran=
ch: release/2=2E7
Gerrit-Change-Id: Ie84c6ab01fa7a8b812b2c785b8f6bba1af2ecb=
45
Gerrit-Change-Number: 2412
Gerrit-PatchSet: 1
Gerrit-Owner: R=C4=83zvan =
Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvp=
n@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforg=
e=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--u+Jn7FLyafE=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>R=C4=83zvan Cojocaru would li=
ke Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2412?usp=3Demail">View Change</=
a></p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; whit=
e-space: pre-wrap;">auth-pam: fix build of searchandreplace() trailing text=
 copy<br><br>The cherry-pick of a79fd623 used the master-only target pointe=
r=2E Append<br>the trailing text with strcat() instead=2E<br><br>Change-Id:=
 Ie84c6ab01fa7a8b812b2c785b8f6bba1af2ecb45<br>Signed-off-by: Razvan Cojocar=
u &lt;razvanc@mailbox=2Eorg&gt;<br>---<br>M src/plugins/auth-pam/utils=2Ec<=
br>1 file changed, 1 insertion(+), 1 deletion(-)<br><br></pre><pre class=3D=
"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;"=
>git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/12/2412/1=
</pre><pre style=3D"font-family: monospace,monospace; white-space: pre-wrap=
;"><span>diff --git a/src/plugins/auth-pam/utils=2Ec b/src/plugins/auth-pam=
/utils=2Ec</span><br><span>index 073f47d=2E=2Eb1e3df1 100644</span><br><spa=
n>--- a/src/plugins/auth-pam/utils=2Ec</span><br><span>+++ b/src/plugins/au=
th-pam/utils=2Ec</span><br><span>@@ -84,7 +84,7 @@</span><br><span>        =
 searching =3D scratch + strlen(searchfor);</span><br><span>         scratc=
h =3D strstr(searching, searchfor);</span><br><span>     }</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-    memcpy(target, searching, strlen(s=
earching));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    strc=
at(temp, searching);</span><br><span>     return strdup(temp);</span><br><s=
pan> }</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/2412?usp=3Demail">change 2412</a>=2E To unsubscribe, or=
 for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"=
http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemty=
pe=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2412?usp=3Demail"/><meta itemprop=3D"n=
ame" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Ge=
rrit-MessageType: newchange </div>
<div style=3D"display:none"> Gerrit-Proj=
ect: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: release/2=
=2E7 </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ie84c6ab01fa7a8b=
812b2c785b8f6bba1af2ecb45 </div>
<div style=3D"display:none"> Gerrit-Change=
-Number: 2412 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>=

<div style=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvan=
c@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Ar=
ne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:=
none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet=
&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt=
;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--u+Jn7FLyafE=--


--===============2679022516144497636==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2679022516144497636==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2679022516144497636==--

