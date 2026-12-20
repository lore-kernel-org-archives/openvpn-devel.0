Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEED7606A32F
	for <openvpn-devel@archiver.kernel.org>; Sun, 20 Dec 2026 00:50:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=R8HG4pG7;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Lt9Acvmv;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=lhXPCVQd;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=gSbXcnab
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xcIGpI1vTyeHyHzDORT05SgB8SfhBmOCSQrR1dd4Rnc=; b=R8HG4pG7bsgEHcLsXDu1YaPK59
	68xiqmrgWRRq0PXKWQnETh3gFLdYXAU+Zpq6JFKJvYGWb/54XXcmZu8LOp8GzfNDv5pU5f/+8X36m
	fDFn5PZkrLbiHp9/vvfvDFSwFEPmR5dZ4lfkF+Z05V8khVxWm0nAQ/qddQB4bHzYz9CQ=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xf57f-000000000I7-3Ln0;
	Sun, 20 Dec 2026 00:49:59 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xf57Y-000000000Hp-2hwY
 for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 00:49:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=oaCxHZdeH9Qw1xZWLJYUWLl8V5kz/047OyR0HsIsmO0=; b=Lt9Acvmv7F/3TUDR0a4MclU7G4
 VERLU2eN/SdZhrRI9+dATJWMzn2bwdKaLXXNjmz5F9zSiePynUWiKdFpHzFQa1cUUg/JdITTTvAHi
 TRGRlIiJsNbtrBHGkJtp6mMem9OYLDpJQHvWMTKbJNvQu67oIBDLQOUTApi/EmGgBSK4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=oaCxHZdeH9Qw1xZWLJYUWLl8V5kz/047OyR0HsIsmO0=; b=lhXPCVQdqUWLhj0juowr3BEh86
 0FrqxXyKEfBGSi1704wHZ/0Do3VZ+DnbNRBdurY7jKpR3KGKPEKmgBGE7GKvil231SHj+Jhf0xnyR
 6ZWA/c0L3gUiecnOR0yPbcrg0dJjnKgOoF8dBVHFM3lnEP7/sw9FqUxweS0BnBY5MJdo=;
Received: from mail-wr1-f52.google.com ([209.85.221.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xf57W-000000002se-3bf9 for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 00:49:52 +0000
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-4a68190a2a7so2591748f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 19 Dec 2026 16:49:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797727784; x=1798332584; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=oaCxHZdeH9Qw1xZWLJYUWLl8V5kz/047OyR0HsIsmO0=;
 b=gSbXcnabFEk6gpQOgMsw+XVQ++r55yzExqRbHl7xal9La9wQHtz+S405HYYw8iRWkK
 LctLsIfepFA1PEwE83xBpVOYDortbb20tCz47TIS8CYdYhIG1HuY0eE1wlKBbsVKouJc
 pgXnG373Xaoe9kCkZRNO2g1mhhcy2mb3Fy3SdWB6Bqz1GjtsbTLhyhWjRcqoMPKFzmAp
 75NalXZJfvL7hiJq5q83Ps90fWpSc7YzUVEkWUi5QG4FgtrDLEOPUNwuS3+2svw8RAE5
 x/8LjYFD7tJCibQMjcwZiMfoBeN5Nj5pdftI6wTOmVd8h13appRyi0FQkj4x+UzEkGVU
 giaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797727784; x=1798332584;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=oaCxHZdeH9Qw1xZWLJYUWLl8V5kz/047OyR0HsIsmO0=;
 b=P8yY+0x/3yXyDDPTcMRhfmO6dLM0SuqE1Dzv5z0fSjLEGV0jzVPPH8HAKStcx83Fsd
 Y5LqCTV+Bq/KYIOlUqHb7MkBQq/Dwzqxn/mGV36m7Y319Z9QampuneWSOnv7rmb7+/V0
 z6P3Bo5I4FsD0dvmPf6GRStL4sDw97CglF7OwR1wLuQ9jcmaYxHfvw7IT7+l3Ter8hVc
 RtnpHtCuIhMPWL/03o1aheiL3crX7QswSO8nNMsbXGo1HK6fZT+HFGhcNUajE0xffIk7
 jqTTA+U+z4yTq7dGm4m9181hcGyCoB+yjdQnMmH0qrns2i6VqnoqzCc+s1l9IDhbRClB
 6xHA==
X-Forwarded-Encrypted: i=1;
 AL+hErFZ8ecd6HC/vaRNDsL6uV1yGYuOOJucZFLMHg1INVtRTeIhRjoYJr7fPLwz0TNia2YAwPL+R2scKEmEPvAo@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFfrterPufonB0c1/l8d52JeS/OTq8W/esrxcnX6RVnvxrWSQcU
 qvd9WsST6NMU9WHAMejwHAYVdBHNygdwLWi7MFb5pLp86IL4PKpaibD9znvC+EoU59kTUXhtv5B
 DJMwQKg0vpcoBp/nb9hjjpHM6XU7q9ojHBaanuB69KCoiJNoR4k6K6M4Qxdy0samWPUHN
X-Gm-Gg: AZFdTZeMG/rznutbjz7gyOIu/bgGxKx3xlEyZ0Hj7rm4Nsggzntrk3fprbBDQ2xzhSe
 f16YzTvToiRLQYazbWeLsm7kLeycCxgnrFg9MQplokCkQ0A8kYyjExV0TQz5hdzjuaKRGExayqo
 j93XhrXTpY+//eJRBg1hWnE9VKQIDfc/7lB+W+Bo9jl5ivik0WYvymybbX3J8fk7Bvu1JGsKF/H
 wmN3M9zkTD8izSwOZEAg0LtWTfIDJw9Pg0HbZK3mEkXbdVaTXVVsxH9qQef0EABQXnuAl/gaMF3
 fRzwC4OvUyWRFUvVU6GPbT5pCJQJaifxoYMMaXYxbLnL5o1GWVeYFpUpT+lzdBdohl2K82RNRsD
 n0tMJQj9sHz0FtQJMmIdzr7NU5p/269/hFCRqSqt/AkDihILZcs/uF5iPlK/MKzDNp8tucJSrNV
 1f/rmXrTAfdgl7axBYAtlPynIbQWkpKE39V5y7cCDrrlmRBDiEk/s1qgl3+a67klZbcV6dXpRZp
 P66gFblTN2jTUiLt0gSvaHhc6YsNw884ojYrtSl1hC9c7BInV7cjg/aWMpN142+n3xm3qERLZxl
 eI5HaruNMxqQgAhRdvS7V8uuu66jBua4Op9WeuiqSiVkRtA4pQY1faNdelKOV2MIJwG9oe9raw/
 2UgOBf2GJwHpNC37RcSjDsS+Rx8sI7lX/C2HsTOX0SMMqjUake+Yo+Rx2cJBVvrbz6a5cHhW5aw
 3t9VktwqC8m33ybXmR0POn18YjN1So0nc5Jfhw2BJAp/28gHtNJVjnHGIZRa62
X-Received: by 2002:a05:6000:4304:b0:4ef:6d76:b6d with SMTP id
 ffacd0b85a97d-4ef6d7616bbmr3614024f8f.51.1797727784137; 
 Sat, 19 Dec 2026 16:49:44 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eedde09e25sm6765015f8f.7.2026.12.19.16.49.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 16:49:43 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 20 Dec 2026 00:49:42 +0000
To: Alejandro <alepacheco99@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: I379c36e1557178d22d3ee27cd6ed51b5c3a2e793
X-Gerrit-Change-Number: 2002
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2002?usp=email>
X-Gerrit-Commit: 67f07faebbc14621f9896437db6a477323bbabe9
X-Gerrit-Comment-Date: Sun, 20 Dec 2026 00:49:42 +0000
In-Reply-To: <gerrit.1792254068000.I379c36e1557178d22d3ee27cd6ed51b5c3a2e793@gerrit.openvpn.net>
References: <gerrit.1792254068000.I379c36e1557178d22d3ee27cd6ed51b5c3a2e793@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkyMjU0MDY4MDAwLkkzNzljMzZlMTU1NzE3OGQyMmQzZWUyN2NkNmVkNTFiNWMzYTJlNzkzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <ef254411e08f388935e138677f76830d047831cd-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xf57W-000000002se-3bf9
Subject: [Openvpn-devel] [L] Change in openvpn[master]: Keep the outgoing
 control packet in a buffer owned by tls_multi
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Arne Schwabe \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, alepacheco99@gmail.com, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com, steffan@karger.me,
 lstipakov@gmail.com, antonio@mandelbit.com, gert@greenie.muc.de
Cc: "Arne Schwabe \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============7252036739547163535=="
X-Spam-Status: No, score=-2.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7252036739547163535==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="qiiBq6Q5Q5Y="; charset=UTF-8

--qiiBq6Q5Q5Y=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Alejandro, Antonio Quartulli, Frank L=
ichtenheld, Gert Doering, Lev Stipakov, R=C4=83zvan Cojocaru, Steffan Karge=
r=2E

Arne Schwabe has posted comments on this change by Alejandro=2E ( htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2002?usp=3Demail )

Change subject:=
 Keep the outgoing control packet in a buffer owned by tls_multi
=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 4: Code-Rev=
iew+2

(2 comments)

File src/openvpn/ssl_common=2Eh:

https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2002/comment/92c1e029_e0fb9cb5?usp=3Demail :
PS4, Li=
ne 640:      * it stays valid when these are freed or moved before the pack=
et is
This is worded a bit too much like a commit messsage for my taste tha=
t expresses the change=2E

I think it would be better to state something li=
ke:

This typically holds outgoing packets from session or key state to avo=
id 
lifecycle issues when when these are freed or moved before the packet i=
s
written to the link=2E


File src/openvpn/ssl_pkt=2Ec:

https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2002/comment/700bf545_fa4b418c?usp=3Demail :
PS4,=
 Line 203:     /* buf now points into memory owned by ks or session (the pa=
yload's
```suggestion
    /* buf points to memory owned by ks or session (t=
he payload
```



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2002?usp=3Demail
To unsubscribe, or for help writing mail filters, vis=
it https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType:=
 comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I3=
79c36e1557178d22d3ee27cd6ed51b5c3a2e793
Gerrit-Change-Number: 2002
Gerrit-P=
atchSet: 4
Gerrit-Owner: Alejandro <alepacheco99@gmail=2Ecom>
Gerrit-Review=
er: Antonio Quartulli <antonio@mandelbit=2Ecom>
Gerrit-Reviewer: Arne Schwa=
be <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@l=
ichtenheld=2Ecom>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
G=
errit-Reviewer: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: R=C4=
=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Steffan Karger <s=
teffan@karger=2Eme>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourcef=
orge=2Enet>
Gerrit-Attention: Alejandro <alepacheco99@gmail=2Ecom>
Gerrit-A=
ttention: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Attention: Antonio Qu=
artulli <antonio@mandelbit=2Ecom>
Gerrit-Attention: R=C4=83zvan Cojocaru <r=
azvanc@mailbox=2Eorg>
Gerrit-Attention: Steffan Karger <steffan@karger=2Eme=
>
Gerrit-Attention: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Attention=
: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Comment-Date: Sun, 20 =
Dec 2026 00:49:42 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: Yes

--qiiBq6Q5Q5Y=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Alejandro, Antonio Quartulli, Frank Lichtenheld, Gert=
 Doering, Lev Stipakov, R=C4=83zvan Cojocaru, Steffan Karger=2E </p>
<p>Arn=
e Schwabe has posted comments on this change by Alejandro=2E</p><p>Patch se=
t 4:<span style=3D"border-radius: 3px; display: inline-block; margin: 0 2px=
; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></p><p><a h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2002?usp=3Demail">View Ch=
ange</a></p><p>2 comments:</p><ul style=3D"list-style: none; padding: 0;"><=
li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/ssl_common=2Eh:</p>=
<ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding=
: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2002/comment/92c1e029_e0fb9cb5?usp=3Demail">Pa=
tch Set #4, Line 640:</a> <code style=3D"font-family:monospace,monospace"> =
    * it stays valid when these are freed or moved before the packet is</co=
de></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break=
-word;">This is worded a bit too much like a commit messsage for my taste t=
hat expresses the change=2E</p><p class=3D"blocks" style=3D"white-space: pr=
e-wrap; word-wrap: break-word;">I think it would be better to state somethi=
ng like:</p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: =
break-word;">This typically holds outgoing packets from session or key stat=
e to avoid <br>lifecycle issues when when these are freed or moved before t=
he packet is<br>written to the link=2E</p></li></ul></li><li style=3D"margi=
n: 0; padding: 0;"><p>File src/openvpn/ssl_pkt=2Ec:</p><ul style=3D"list-st=
yle: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p st=
yle=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2002/comment/700bf545_fa4b418c?usp=3Demail">Patch Set #4, Line 203:<=
/a> <code style=3D"font-family:monospace,monospace">    /* buf now points i=
nto memory owned by ks or session (the payload&#39;s</code></p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">```suggestion<br>    /* buf points to memory owned by ks or session (th=
e payload<br>```</pre></li></ul></li></ul><p>To view, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2002?usp=3Demail">change 2002</a>=2E=
 To unsubscribe, or for help writing mail filters, visit <a href=3D"https:/=
/gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div items=
cope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=
=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"u=
rl" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2002?usp=3Demail"/><=
meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D=
"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"display:no=
ne"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Bra=
nch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I379c36e1=
557178d22d3ee27cd6ed51b5c3a2e793 </div>
<div style=3D"display:none"> Gerrit=
-Change-Number: 2002 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 4=
 </div>
<div style=3D"display:none"> Gerrit-Owner: Alejandro &lt;alepacheco=
99@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Ant=
onio Quartulli &lt;antonio@mandelbit=2Ecom&gt; </div>
<div style=3D"display=
:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </=
div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;fr=
ank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Review=
er: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-Reviewer: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div=
>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;ra=
zvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer=
: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"display:n=
one"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&=
gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Alejandro &lt;ale=
pacheco99@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attent=
ion: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-Attention: Antonio Quartulli &lt;antonio@mandelbit=2Ecom&gt=
; </div>
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocar=
u &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-=
Attention: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"=
display:none"> Gerrit-Attention: Gert Doering &lt;gert@greenie=2Emuc=2Ede&g=
t; </div>
<div style=3D"display:none"> Gerrit-Attention: Frank Lichtenheld =
&lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-=
Comment-Date: Sun, 20 Dec 2026 00:49:42 +0000 </div>
<div style=3D"display:=
none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-H=
as-Labels: Yes </div>

</body></html>
--qiiBq6Q5Q5Y=--


--===============7252036739547163535==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7252036739547163535==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7252036739547163535==--

