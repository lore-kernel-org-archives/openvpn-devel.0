Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2AE6606A327
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:41:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=SgKsxOaT;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=YUjixOwF;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=I77BRKs+;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Mrkc8Blq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=v9qAS/Zf9wkCZ5ftpjpCj+wxqpHkT3/X6DK5UDpMk10=; b=SgKsxOaTXHmo9rwOkyRW3+IENZ
	1iSCxqL0LGVeWPw/TU3KCOmLu5f2LxH1/6M6tEA7c7jer14ZAT8zyhc2PzvC6LR7Pjh48aXfbhahb
	BGScM4sot31sg1gFssrH1vqizpetSGkHNIePCujzXtsDyR3RmXoDsc4AUOva0vbi8R6Q=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY3VK-000000004g2-1Z27;
	Mon, 30 Nov 2026 15:41:22 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY3VB-000000004fq-0T9f
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 15:41:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=aeyscBVM4Mh3qUFjUnKSCP/Ml+7gKpTDnVF3+ROxXKs=; b=YUjixOwFHbW8BwEVcFzxzD5Fah
 oHhQddArcp7YfaKDZFoKioliwYwfkHeDQSMIRuvxfSpxy4UYFBUDvM3HzHGyVfVUGDM7DqE3bpoxc
 i0JPgko+6lphD347mH/5FK24Gfy9L1G5HJ8L3InKaiM3uQfNv6tW8YEaYeT36El5V/44=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=aeyscBVM4Mh3qUFjUnKSCP/Ml+7gKpTDnVF3+ROxXKs=; b=I77BRKs+iOc5E+dLXgEtKlKOD6
 CWGPfi6dQjq9X5+3jGppMKZXmSTad8oI+Cye5L60eGMQoOWfQl2/PsTGMSX69HE6d045AG8qvOONi
 BDkGeNAGpt/G0bg1K+mg8VeNhozASBtPgD/DYarHdXGXVKv6eyMsWfMcKqb0dMr/t3Mc=;
Received: from mail-wm1-f42.google.com ([209.85.128.42])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY3V5-000000007rr-0aUU for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 15:41:09 +0000
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bb666304fdso100453895e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 07:41:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796053260; x=1796658060; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=aeyscBVM4Mh3qUFjUnKSCP/Ml+7gKpTDnVF3+ROxXKs=;
 b=Mrkc8BlqysSFVfvQZadZlsNp8A/27y7DYV4HSD6k5qQzCRrKfX6QnIctJPDaKPvMdS
 3cRmDRtRNTQpjE83yB8RzOi5B5/sxAw++GKDkei9bnDaVqzcZQTbgyPPgPKfBN3cw3Ij
 KpGtBWQjEVkk9q+872VsE2A1PM8IZ6i+MsbiuGtWdvvM9T8e0+x6RdnwnGAlzrEcns2y
 GPB20RZhCCiH79O3JN0aXW467+5BZUhihTU49HjWCDmrU8hc24fRCJ826MibSvs1LLau
 rMqKSn4f1+zPxrauwyYyO4TN+8y8DP3Wo5KXmRg0NoI3TEL58Bsg4HKGJzTNyeru70zm
 d9vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796053260; x=1796658060;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=aeyscBVM4Mh3qUFjUnKSCP/Ml+7gKpTDnVF3+ROxXKs=;
 b=KhbSaSUinxtgF3ODDeMDByE9CMZgc/FL1OYe/10XftYRN6dB9xweXlK/6nVeE/7Bcp
 QFQJ6ZhdQNVUhyRexOF/Egm3uCme4yvc0s+k3wEgjuDYP3dhqP43dJ5eIvSeYBxxgF3s
 XHXF/j61O6hPUKtn3GP/N/CN0CWIar3weFtch2sv2ryzZXBU3Ne+ATYZAQT4epwXHXWP
 LuIpB7flqO1fA5p+uQVe5JaIXLTcullDqIYnC/eYO0zAMvtBSng5lM13r3sZwodW0hyq
 PbB8LCS34ejWlmRZ0Ja5Vf35GzWZlFJ9NQ8maxttHX4YnMuMJVA238ZqiZpxgTAufAgK
 lfWQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHCDmoBj8cgUH0zXcJQzk1ce+HJWgn7Bvc3wHUj0MdE1iDpapX3NhvmLdNt4CDDFOlmUQCFs/bBoLI0gcHl@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+SdIbXMWoSxfZG96av9f+NrsDIYS0QyK3XnOM4p25cCae2RN/Y
 2Q5yPtwU4w4KBrGnGQ45Siy2+9ZBDC3Ciibw43rT/MM9afY46N3pC4eaT4yhh6RmrXWUyACUiZI
 q97HlgNX7VZq5tP28X1v8sRdoquFupJGCWz6Sh3kGHwOsMr+i17YN6Oxjp3yllIzsjhqF
X-Gm-Gg: AZFdTZejzuJ8BRGLdc+NeR4yRMihbL4jXKl+9/C1+O9nor5dpGbOsYKBcwCnl9j99rG
 EbBDgRBPsGzu9oaYhZkXOGkye3NBHJni1oNyMDoJik1LPsX/P5Y1GBwaEvyETtBr/eg4t1lQl/0
 uJ0qbYtMJwZcwm2XvGlViO+R16g+M14WIAoIcX7oF6DUaM8nfrkjsPU92s0ewZSUzFGo0ulnYLn
 WemsZp9nL3RX6MLAerUSBMESkYtZ4YTPr0NIJojhd3HOVAyIbEGC9ZW8KEwEQS+xSxVEjA4kABr
 L7+zP7l7XJMTw+OFuEOQhAG/N294SMAIPcGemWkGaGAqSoFHuOvJPeFyL22FeAzbKsPvB9CQzeu
 tEpD+mD64ZLWudV+HNAgRZ+4wdsl4W3GGm7QzB48ZJ+uiu3Q5Yg1KvuPGkR3u0pSv98gXLzYVQx
 9OzudSqH6T1B2F0xydC++PgFDj5Lap/Quy9VPXQHKV7OfeARyYAK4Sc1cdRCkg0yr92yJrKhO2h
 SdUxDHeJp5DNMbK7RXXUOwLk4YQIgJmjJ2n/XseUYVjNkfRSsPhcXVCm4IxXmbGUrwb+Sc6gKWY
 +HA2vH2+9LxJQaqojLjgt5iDF46Rz9slR6ALKAMTUJ8S13mZNYRjO9ygr2sIL8/z+aW0XgmN6/g
 juANbHqt7l+ZKzaLY/h8c1MGd1BqtdXMmCG7quMP3+CIPz2vWyB51KCnA2XQFs0boqya2eCrF88
 JPEocMkzGEMqfLw7M=
X-Received: by 2002:a05:600c:468b:b0:4bb:5fd1:92aa with SMTP id
 5b1f17b1804b1-4bb888160c2mr724818735e9.15.1796053260341; 
 Mon, 30 Nov 2026 07:41:00 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb88442995sm992725065e9.2.2026.11.30.07.40.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 07:41:00 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 15:40:58 +0000
To: Aravind O R <aravindor@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2
X-Gerrit-Change-Number: 2213
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2213?usp=email>
X-Gerrit-Commit: 9cbbf819dcc352e59843110c3bb0ceae5378245d
X-Gerrit-Comment-Date: Mon, 30 Nov 2026 15:40:58 +0000
In-Reply-To: <gerrit.1794933726000.I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2@gerrit.openvpn.net>
References: <gerrit.1794933726000.I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0OTMzNzI2MDAwLkk4ZmUyY2JlYWRkZTNiYWQyMTg1YzRjZWU4MjRlZDJmZTMwN2UyOWUyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <1388e21ed4e775b84183b7179cc07ef15290e4ad-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xY3V5-000000007rr-0aUU
Subject: [Openvpn-devel] [M] Change in openvpn[master]: configure: add
 compiler and linker hardening flags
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
Reply-To: frank@lichtenheld.com, aravindor@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1768144088417316061=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1768144088417316061==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="VCzmZWt/nd0="; charset=UTF-8

--VCzmZWt/nd0=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Aravind O R, Arne Schwabe=2E

Frank L=
ichtenheld has posted comments on this change by Aravind O R=2E ( https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail )

Change subject: confi=
gure: add compiler and linker hardening flags
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 3: Code-Review-2

(1 comment)=


File configure=2Eac:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213/com=
ment/91721d21_2bba4c6e?usp=3Demail :
PS3, Line 1300:     ac_c_werror_flag=
=3D"yes"
This does not seem to do what you imply it to do (at least not alw=
ays?) I have enabled logging config=2Elog in the buildbot=2E And what I see=
 in the log there is

```
configure:20893: checking whether to add -mbranch=
-protection=3Dstandard
configure:20916: cc -o conftest -D_FORTIFY_SOURCE=3D=
3 -fstack-protector-strong -fstack-clash-protection -fcf-protection=3Dfull =
-mbranch-protection=3Dstandard -g -O2 -std=3Dc11 -Wstrict-prototypes -Wold-=
style-definition -Wconversion -Wall -Wextra -Wno-unused-parameter    confte=
st=2Ec  -lnv >&5
configure:20916: $? =3D 0
configure:20925: result: yes
```=


Note that no -Werror was used here=2E I'm not quite sure why -Werror is r=
equired here=2E I tried this on a FreeBSD 14 system, and as you, I could no=
t reproduce it=2E For me it errors out even without -Werror=2E So there is =
still some difference here=2E But in the FreeBSD 15 worker it clearly does =
not fail without -Werror but then the commands start to fail when -Werror i=
s actually used=2E

So please make sure that -Werror is always used for the=
se checks=2E Similar to what
`ACL_CHECK_ADD_COMPILE_FLAGS` does=2E



-- 
T=
o view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail
T=
o unsubscribe, or for help writing mail filters, visit https://gerrit=2Eope=
nvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project=
: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I8fe2cbeadde3bad2185c4cee=
824ed2fe307e29e2
Gerrit-Change-Number: 2213
Gerrit-PatchSet: 3
Gerrit-Owner=
: Aravind O R <aravindor@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-o=
penvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=
=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
=
Gerrit-Attention: Aravind O R <aravindor@gmail=2Ecom>
Gerrit-Attention: Arn=
e Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Mon, 30 Nov 202=
6 15:40:58 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: Yes

--VCzmZWt/nd0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Aravind O R, Arne Schwabe=2E </p>
<p>Frank Lichtenhel=
d has posted comments on this change by Aravind O R=2E</p><p>Patch set 3:<s=
pan style=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padd=
ing: 4px;background-color: #ffd4d4;">Code-Review -2</span></p><p><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail">View Change</=
a></p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li styl=
e=3D"margin: 0; padding: 0;"><p>File configure=2Eac:</p><ul style=3D"list-s=
tyle: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p s=
tyle=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/2213/comment/91721d21_2bba4c6e?usp=3Demail">Patch Set #3, Line 1300=
:</a> <code style=3D"font-family:monospace,monospace">    ac_c_werror_flag=
=3D&quot;yes&quot;</code></p><p class=3D"blocks" style=3D"white-space: pre-=
wrap; word-wrap: break-word;">This does not seem to do what you imply it to=
 do (at least not always?) I have enabled logging config=2Elog in the build=
bot=2E And what I see in the log there is</p><p class=3D"blocks" style=3D"w=
hite-space: pre-wrap; word-wrap: break-word;">```<br>configure:20893: check=
ing whether to add -mbranch-protection=3Dstandard<br>configure:20916: cc -o=
 conftest -D_FORTIFY_SOURCE=3D3 -fstack-protector-strong -fstack-clash-prot=
ection -fcf-protection=3Dfull -mbranch-protection=3Dstandard -g -O2 -std=3D=
c11 -Wstrict-prototypes -Wold-style-definition -Wconversion -Wall -Wextra -=
Wno-unused-parameter    conftest=2Ec  -lnv &gt;&amp;5<br>configure:20916: $=
? =3D 0<br>configure:20925: result: yes<br>```</p><p class=3D"blocks" style=
=3D"white-space: pre-wrap; word-wrap: break-word;">Note that no -Werror was=
 used here=2E I&#39;m not quite sure why -Werror is required here=2E I trie=
d this on a FreeBSD 14 system, and as you, I could not reproduce it=2E For =
me it errors out even without -Werror=2E So there is still some difference =
here=2E But in the FreeBSD 15 worker it clearly does not fail without -Werr=
or but then the commands start to fail when -Werror is actually used=2E</p>=
<p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;"=
>So please make sure that -Werror is always used for these checks=2E Simila=
r to what<br>`ACL_CHECK_ADD_COMPILE_FLAGS` does=2E</p></li></ul></li></ul><=
p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213=
?usp=3Demail">change 2213</a>=2E To unsubscribe, or for help writing mail f=
ilters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demai=
l">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailM=
essage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/=
ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2213?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Chang=
e"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment =
</div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div sty=
le=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:non=
e"> Gerrit-Change-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2 </div>
<div=
 style=3D"display:none"> Gerrit-Change-Number: 2213 </div>
<div style=3D"di=
splay:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display:none"> Gerrit-=
Owner: Aravind O R &lt;aravindor@gmail=2Ecom&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; =
</div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;=
frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: =
openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Attention: Aravind O R &lt;aravindor@gmail=2E=
com&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe =
&lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerr=
it-Comment-Date: Mon, 30 Nov 2026 15:40:58 +0000 </div>
<div style=3D"displ=
ay:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerri=
t-Has-Labels: Yes </div>

</body></html>
--VCzmZWt/nd0=--


--===============1768144088417316061==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1768144088417316061==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1768144088417316061==--

