Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 520EF606A680
	for <openvpn-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:05:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=QHMiqsXN;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=P7EHWg6I;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=I6HR6hKt;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=CO4M5+p2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Hx+6s97V2Fmd/w2+0AjnFv93R6ITfJwBMlQOki2VtCk=; b=QHMiqsXNpRhjAai0/slS3P1LzL
	o/k/4bV/+1z+MscuXraStOCnhZb/IE6FspvuEZvPnJJF36llermkJ5Ks/YdYCu26KY3x61+98JtAc
	PPrF3NnQOsO2GA0FyZyjoQhXPOlhKbG7zG/trENHwDeE8op7YYg2qa4EKC/MWdnAsdq4=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbKAu-000000003Tx-2vuD;
	Wed, 09 Dec 2026 16:05:48 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbKAu-000000003Tq-0kBH
 for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 16:05:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=K32pYMpxM5E4xrfXzUCRGgpmlnYIH/d8cYzx7Mr/S7g=; b=P7EHWg6Is4YGq7gAr0UOp0l7mK
 ZeKUSu8mL92qzzUB5G01jnxcvxVKOM4GYvikFs4YJ5j4CNqpqfuIjWjmv2RB62MFTpdJgvRLHT/T9
 vZNnZT/CiXW2d9UoAcZPuqZvuLwdXf0MTMJTS+QGexTZDS0r41JvBvo+IpeR2yE9g6bQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=K32pYMpxM5E4xrfXzUCRGgpmlnYIH/d8cYzx7Mr/S7g=; b=I6HR6hKtvxdxQUGeVT1xQK6K/g
 Iq8ty5OHtn624XPen7tw6d+vermZWr4b7u5uA3PqPfdRyCpEXqZhy4vyydfywgCQTik+VmfgxFeEW
 438rM9p3Fg+MY5qv9RVpU4mBW3bvNSeh0JzWd7DYRLZkRO/RmGQs4J/Kfu0pU/0Wz6kA=;
Received: from mail-wm1-f54.google.com ([209.85.128.54])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbKAs-000000008I2-1XjL for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 16:05:48 +0000
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4a2d6d01ecbso7314525e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 09 Dec 2026 08:05:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796832340; x=1797437140; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=K32pYMpxM5E4xrfXzUCRGgpmlnYIH/d8cYzx7Mr/S7g=;
 b=CO4M5+p2KhTyGtr3Q8bPO3xgjB68ij5vIC6GDb5/9OdrGgnddXgJ4L5GrAFqrXHkIB
 wxBC9bCAObF73QO1LVwYZG3m0P0oSYlunG6eJYWYAY+B5i0fFuHmn7AxuhWSKN46oECK
 HUHR1k4EwHrcI5HwoA79ypsVRhO8ZWyGo4we9m5ZainVU+TeSmtDDT1HOSQ/1vUa3fqP
 ukoyDEBln+7sLVNPfWCqN8O9jTbdD3ZaTyHHWHvgJvrLDqYh/Yz7zSRluiYjaetUl2xV
 /OhzrUV7pB3Et6DWQlX95oSFvxi96xUZSAeHB/HiKzQo9GXpTDustaaX7kxV/phpL99F
 BZ4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796832340; x=1797437140;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=K32pYMpxM5E4xrfXzUCRGgpmlnYIH/d8cYzx7Mr/S7g=;
 b=RRP3oe3uV9WxiNyvSYD87RRLqE/EHelnsKQ//3vQilyzo733wblS9L9SEIgbdf4llS
 c2R5rsVOkI+7Gz7C7FdIK9qFS8K73Yz8R0r79w0hGhqraFRH9SK9xEELNCasEc/3WfIS
 RM9uubnLYjDrzJm09ExhQcbdvwN+Cb9i0NSoESWxZDmGSsntvxM0IfzWmRMnrZUHYxGY
 kAryBO8bSD/o7fAOb0R85EiVFodv9uOZoyMnjGRBUTIgKbAIi+cwN/ezGxnXy14jbMEV
 wNocfCu+2p4vzKhGq/ZME5ZWdL/XLK0JXPeKe7tJCgYrRFMj23vUy5x3QgA2+E2qgYSZ
 EX6w==
X-Forwarded-Encrypted: i=1;
 AL+hErF7oXktSiAW1EwnNYpEEJQ9g56gGI5FQRSu7OLqlIJLZO+cQwF+uv5sJXRwFNL/VqWhu1xhOt+KhIjexcNU@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8xj8s/YEgKWegFijgo1rKVH3Z0cRXf9VNJaU3GkmAMG5ayi24q
 I3TEbhgSKZllVIzEjKiVI8yospgtu5Gxlg8YFhUZKEHHDxjzUiwV0aYwhYO0XZ7XpcHX8VZSptZ
 /H09yrdq+sRARkrxng101fr6BYuHHxD5VxG2BgBEATnxlThjozJ/CgJXaoFZlOqumjqvx
X-Gm-Gg: AZFdTZekW7pB1A6hICaE1vI1XNYfsXsh0acJMrpudgvOrMaPEOLQlhDW7YY7OxjbU2c
 FFSzggExOw7dBL5eos/a85TemXUBebU1UwKf5GpVmX5gX+av7w+MBnZJI6qs7L7VDOL8MZ5vz3q
 wmzWPAGkG/wjhoHfAGlS5PJzu0jnc7N4dKJ/mp96MoEGQTGeBdggpa5aO0x801uCY8FKzK1vIAZ
 qxiVKKMmMhEPrGEXm86+23QGJk5yk8hjqsiku0Kf/Ayokzh9VnX00LOOXysrwsI88+bQrEB0L2C
 /cuh3UMtyOGCQMsDteJEotCjAmgOWHNPfc50zrwhqB6yVJ2TziR5iLQuZVJfafUbzOx3564adnK
 bvuLIDt9YtU96AJZxfCiWB/2sXq5tLBwCaLgGMmrvqYd7FffEHrWWoUH7RRXXd9AKImnMaIKEbj
 Env4u52mgjC76JgcDelSH0ncjMtiO4JaFBlW4/Nqr5NQ8IU0AsZ7gCUL7GYeygX59bSx2jtjl1k
 3Qjpuqno4sJC34kOAq/ySq2A/HM46Ws/la1tYPT9wu+2V9YMfQxtROrE6C31yKyfj6QRB7xh5pV
 SMckH44aXrpLV+xv3SlvuZmAs/8NgJIA0tOMTRJKXqV7rNmGR2LWjjQrmLg6khuPYFwu1l1JkDq
 GjxciOl4bJypp/A/8X1YA6skaSZI/0d/DO+FhoXv0s8JhN22KcESinCkUp1SGklX1Zm4zK/lXEL
 OjNcIDgRmgW/suyeziUBIfVSqjUwQabqHW/tE=
X-Received: by 2002:a05:600c:3493:b0:4a2:1612:637a with SMTP id
 5b1f17b1804b1-4bc0ed3bd4fmr62185705e9.16.1796832339249; 
 Wed, 09 Dec 2026 08:05:39 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc0ed58c05sm53979385e9.1.2026.12.09.08.05.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 08:05:38 -0800 (PST)
X-Google-Original-From: "Marco Baffo (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 9 Dec 2026 16:05:37 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: Ib20f4965f25472f47b98981d54eaf4e2269d7408
X-Gerrit-Change-Number: 2360
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2360?usp=email>
X-Gerrit-Commit: 8d29860ff9cec246aa56dd54ccfd78761f7a37e4
X-Gerrit-Comment-Date: Wed, 9 Dec 2026 16:05:37 +0000
In-Reply-To: <gerrit.1795779011000.Ib20f4965f25472f47b98981d54eaf4e2269d7408@gerrit.openvpn.net>
References: <gerrit.1795779011000.Ib20f4965f25472f47b98981d54eaf4e2269d7408@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1Nzc5MDExMDAwLkliMjBmNDk2NWYyNTQ3MmY0N2I5ODk4MWQ1NGVhZjRlMjI2OWQ3NDA4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <58c906d4306950141af34b8af845dec595fc86c0-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xbKAs-000000008I2-1XjL
Subject: [Openvpn-devel] [M] Change in openvpn[master]: options: preserve
 local DNS across PUSH_UPDATE
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Marco Baffo \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: marco@mandelbit.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, heiko@ist.eigentlich.net,
 antonio@mandelbit.com
Cc: "Marco Baffo \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1780732067233095230=="
X-Spam-Status: No, score=-1.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1780732067233095230==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="aKpPTe/GWJc="; charset=UTF-8

--aKpPTe/GWJc=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Antonio Quartulli, Arne Schwabe=2E

M=
arco Baffo has posted comments on this change by Marco Baffo=2E ( https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2360?usp=3Demail )

Change subject: optio=
ns: preserve local DNS across PUSH_UPDATE
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 4:

(1 comment)

Patchset:

PS3: 
>=
 the patch per se looks good=2E Still a few questions: [=E2=80=A6]
- a DHCP=
-only PUSH_UPDATE could leave the DNS script using the old address=2E The f=
allback is now rebuilt when there are no explicit --dns servers
https://ger=
rit=2Eopenvpn=2Enet/c/openvpn/+/2415

- dns-down should get the old setting=
s=2E It now gets the same settings we passed to dns-up
https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2414

- the clone has the pre-connect values=2E The =
Unix socket backend can disable the script after the pull so we copy the li=
ve fields to keep it disabled during the update



-- 
To view, visit https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2360?usp=3Demail
To unsubscribe, or f=
or help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings=
?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Br=
anch: master
Gerrit-Change-Id: Ib20f4965f25472f47b98981d54eaf4e2269d7408
Ge=
rrit-Change-Number: 2360
Gerrit-PatchSet: 4
Gerrit-Owner: Marco Baffo <marc=
o@mandelbit=2Ecom>
Gerrit-Reviewer: Antonio Quartulli <antonio@mandelbit=2E=
com>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Revi=
ewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: Heiko Hund <h=
eiko@ist=2Eeigentlich=2Enet>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>
Gerrit-Attention: Antonio Quartulli <antonio@mandelbi=
t=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit=
-Comment-Date: Wed, 09 Dec 2026 16:05:37 +0000
Gerrit-HasComments: Yes
Gerr=
it-Has-Labels: No
Comment-In-Reply-To: Antonio Quartulli <antonio@mandelbit=
=2Ecom>

--aKpPTe/GWJc=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Antonio Quartulli, Arne Schwabe=2E </p>
<p>Marco Baff=
o has posted comments on this change by Marco Baffo=2E</p><p><a href=3D"htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2360?usp=3Demail">View Change</a></=
p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D=
"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; pad=
ding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-=
bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2360?ta=
b=3Dcomments&amp;usp=3Demail">Patch Set #3:</a> </p><p><blockquote style=3D=
"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">the patch p=
er se looks good=2E Still a few questions: [=E2=80=A6]</blockquote></p><ul =
class=3D"blocks"><li>a DHCP-only PUSH_UPDATE could leave the DNS script usi=
ng the old address=2E The fallback is now rebuilt when there are no explici=
t --dns servers</li><li>https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2415</li=
></ul><ul class=3D"blocks"><li>dns-down should get the old settings=2E It n=
ow gets the same settings we passed to dns-up</li><li>https://gerrit=2Eopen=
vpn=2Enet/c/openvpn/+/2414</li></ul><ul class=3D"blocks"><li>the clone has =
the pre-connect values=2E The Unix socket backend can disable the script af=
ter the pull so we copy the live fields to keep it disabled during the upda=
te</li></ul></li></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2360?usp=3Demail">change 2360</a>=2E To unsubs=
cribe, or for help writing mail filters, visit <a href=3D"https://gerrit=2E=
openvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemt=
ype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action"=
 itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2360?usp=3Demail"/><meta itempr=
op=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:no=
ne"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"> Gerrit=
-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master=
 </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ib20f4965f25472f47b9=
8981d54eaf4e2269d7408 </div>
<div style=3D"display:none"> Gerrit-Change-Num=
ber: 2360 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 4 </div>
<di=
v style=3D"display:none"> Gerrit-Owner: Marco Baffo &lt;marco@mandelbit=2Ec=
om&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Antonio Quartul=
li &lt;antonio@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerr=
it-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mai=
lbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: Heiko Hund &l=
t;heiko@ist=2Eeigentlich=2Enet&gt; </div>
<div style=3D"display:none"> Gerr=
it-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>=

<div style=3D"display:none"> Gerrit-Attention: Antonio Quartulli &lt;anton=
io@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attention=
: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Comment-Date: Wed, 09 Dec 2026 16:05:37 +0000 </div>
<div=
 style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"displ=
ay:none"> Gerrit-Has-Labels: No </div>
<div style=3D"display:none"> Comment=
-In-Reply-To: Antonio Quartulli &lt;antonio@mandelbit=2Ecom&gt; </div>

</b=
ody></html>
--aKpPTe/GWJc=--


--===============1780732067233095230==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1780732067233095230==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1780732067233095230==--

