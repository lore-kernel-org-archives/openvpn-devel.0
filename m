Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39B58606A336
	for <openvpn-devel@archiver.kernel.org>; Thu,  3 Dec 2026 21:15:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ZP+Ur0hh;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Rl9ln90F;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=U5HdNsvt;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=JyCRRzx6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FP9dlUNti9rLg4kCixvytbFbIgfpU3nZPGsWngPkZq8=; b=ZP+Ur0hhFi+P1dleUpvfV4bwL+
	UAORSYdOIa1TDhLVVVn0wDwKGMQaq3GyLu1SxecNgnE4URNvvbM2crnUVDhcDt8A5kyKK2f75zncW
	vuGQlnR6TtadOPt/ebJY08BcU8WG7tUuxgTKn+Za2jyoK5ZifyCdcExU3wvw0MvZokdE=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZE8n-000000001GN-2sHv;
	Thu, 03 Dec 2026 21:14:57 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZE8l-000000001GF-32u9
 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 21:14:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=CEcP3l1HgA0HOZYmSLGL39Kp534NAiMacTF8XcUkLYQ=; b=Rl9ln90F7jHv3OZHqk9i02DHfy
 6+R9QsW+8P0SQzc0OePNavi8hfuJxo/MqpXJ1y3/9vSFjeZ6fQmfakBzF5cKcHHauNJQTUxKAKufi
 hLFIHfN27HzaYR6XXD/m7wvucxjGQrNDxOY4TbBiEfs9pS54Z8pIp0/vTKc+hE1Unvls=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=CEcP3l1HgA0HOZYmSLGL39Kp534NAiMacTF8XcUkLYQ=; b=U5HdNsvtl1ZUaAIdo+6tH/ard+
 b0TRQ8y4Y7CjZi1XGoC2TKr5MXVIBcC2OuJabr9qwj2esCQHGVh2Ujdyt4A2/e469g9km9RO002zb
 uYo5TpUwqwusLV9dVpuhhDu2evydw5teZtSo+F+Xe4aQyBE9sXJwCfocOIWRzGYhNcNs=;
Received: from mail-wm1-f49.google.com ([209.85.128.49])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZE8i-000000002Wq-1BrM for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 21:14:55 +0000
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bb6c7b6dbdso2211385e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 13:14:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796332486; x=1796937286; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=CEcP3l1HgA0HOZYmSLGL39Kp534NAiMacTF8XcUkLYQ=;
 b=JyCRRzx6xTgZx61qjSrmNxVuYGH3tDGAV2KOA1tng2FEQE4sCyw6tnkDsfXTU3CVPF
 RL4t4pNzRTIyIvCpacCh9w6epvQWDKTA9wPAQIP3myp1szria++yYCuD3euRWw2YH4HY
 U3H5EGP94Ij+RBvIBg5qeiMHtuDRRKISFC/9Ege780wTizVjG6v6y894Gc6FTGmsfKqo
 n3TWigKhzxyLBJvKgJj/3jagNf+wwUjKExlSK1JIM40KFJT03hVAeceiRMhDqgFcb0jX
 L4/pK0+cLClUwPK/SH/tLYtA9CZwqttFonsIL9xAyRf1EOPl81q2BNuUp6+IfLV8ekxu
 xvmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796332486; x=1796937286;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=CEcP3l1HgA0HOZYmSLGL39Kp534NAiMacTF8XcUkLYQ=;
 b=HyuEZkVcFgkrmICTsjVOD0ehEBxeXkda+oAQGWP453aJ/FaN42bugObcoG7f8m4ECq
 OrTUwdsjUQ10hLSFLQyFUqugOmszsCDP9GTar1ROls9D1SascIT77ftFw9OfLxQRTeLg
 rAwaH1rKxjeAHuvB9DdZvVhOXYfI8Si0o3qyupK/2bABdOvVzqM0e1N/3UWsTyUTD/Id
 NZ/bbyMMIzxGBzmhzDBPipaolQFL4TH+TrOsZcOxY+NBEb9fjaeFIOyTeBPwB13uZRSO
 ZoOUJDE1aCJ387Fg+o5g8TI6Vv8MKOjGSQbGcuJRxdbCZj5J1XxQcS/MQ9AsZ9+n3yiJ
 hpLg==
X-Forwarded-Encrypted: i=1;
 AL+hErESAUpNfaw+7dWenEd3uV3Y5MI1ytrN+W2dItIM02c4zjxyXoXio32KKdwzg5sgH/vQh9pgsBZHxdxtaBGB@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8aI4yZoxtYKON8O8aLRQX9uiIJyoh/nqA/H3giKMDjp3ZmiTKa
 hdL1m4SPOS4sXlLOrHOwvT8cEzY++1BsvWZNBjYSczaZoqu1DunwTmnX4cgCmfvurAgpCll6Vf2
 ZYJJiK8dbJCNCBh9IbT5TW3Vmh4FUMhZC6OOiz+dw1XSliD4CynUfcZO2PLxMclGl3hwJ
X-Gm-Gg: AZFdTZdaRkwbK8/wUnMa2GkDzOZhrhp+gRVjtIRk3WEOBlFfmG0aAMpKydM7L9xbZL4
 vLrApU4CaqC+m3V2bu5Coai/umnl99rP8X8KQg94yd2WfqGOCcIV2dLOXgsgYYqtMVUzzMxy83B
 i52rk7OzUmm2taNcMYIHZmyjNxd/DlNrrBQcswj5yaK90p4rqUqpobZOaIiE7iWLjc+xM/QIT+f
 wn1g4zxhoMRNTJGyV1oJBRWz5NbgucweK4cNzY1awGzhYZhxbQb9eBs1r2WczwNR9aHGhDy1ZOP
 9V5Paq7w+tDxA1O37AlylRPmz8n6tO9ZFY7thpk45FbSLmPZjpkObAZdyCgGaMKIkCbmLShb8qo
 zO2cvpHKhm7dCTlRHb5UfPKBUZ4oN/GwyS9Cuxwm5Xne0cuzHKHG9Aq1DHXWxxkVzneTW1ttnsB
 0PDwKJzyRIEdm2viMsmpALfai4OlBSZiutZl11dGXav1xXF6mKgq2tYsFDIalXXnSxZTNdE2FML
 7QFNozFbdoPtx5WXF6x4nkChPFCh6K4FNVjG7Qah4JN4Lii/KzHMZpieg262ulJUanC4HU0VqJo
 ybzHZ1dkFJZ9oVUa8afgBFjFZ35fdR7BI3xXZrAdhxpd9oWGl31zMgcGtCQShur4lCU8l82jNME
 8gcdXoUBzQo/o9DJA2TL51KVprmzrZOnIbBdaeLzh5Qy8UxsjrMpsH+Bweo4j6FK9RdYG0Y0UZy
 7lWjpfJ2ULMnnYWQ==
X-Received: by 2002:a05:600c:4e45:b0:4bb:e633:e0f0 with SMTP id
 5b1f17b1804b1-4bbe633e2c7mr38521845e9.29.1796332485517; 
 Thu, 03 Dec 2026 13:14:45 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00792c9sm108969925e9.3.2026.12.03.13.14.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 13:14:44 -0800 (PST)
X-Google-Original-From: "Antonio Quartulli (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 3 Dec 2026 21:14:43 +0000
To: Marco Baffo <marco@mandelbit.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ib20f4965f25472f47b98981d54eaf4e2269d7408
X-Gerrit-Change-Number: 2360
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2360?usp=email>
X-Gerrit-Commit: d126bf6523147d534a5f6f4c31ff989476cd733b
X-Gerrit-Comment-Date: Thu, 3 Dec 2026 21:14:43 +0000
In-Reply-To: <gerrit.1795779011000.Ib20f4965f25472f47b98981d54eaf4e2269d7408@gerrit.openvpn.net>
References: <gerrit.1795779011000.Ib20f4965f25472f47b98981d54eaf4e2269d7408@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1Nzc5MDExMDAwLkliMjBmNDk2NWYyNTQ3MmY0N2I5ODk4MWQ1NGVhZjRlMjI2OWQ3NDA4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <c111df6ea03706dc3e4a4633b70d99889d478330-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZE8i-000000002Wq-1BrM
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
From: "Antonio Quartulli \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: antonio@mandelbit.com, arne-openvpn@rfc2549.org, marco@mandelbit.com,
 razvanc@mailbox.org, openvpn-devel@lists.sourceforge.net,
 heiko@ist.eigentlich.net
Cc: "Antonio Quartulli \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============0593706438703280006=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0593706438703280006==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="L5SoCkz5JdA="; charset=UTF-8

--L5SoCkz5JdA=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Marco Baffo=2E

Antonio=
 Quartulli has posted comments on this change by Marco Baffo=2E ( https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2360?usp=3Demail )

Change subject: optio=
ns: preserve local DNS across PUSH_UPDATE
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 3:

(1 comment)

Patchset:

PS3: 
t=
he patch per se looks good=2E Still a few questions:
* I am not sure I read=
 this correctly, but what happens when an UPDATE contains just the "dhcp-op=
tion DNS" part? is it processed by the DNS script?
* Another thing I noted:=
 the dns-down script is invoked with the new DNS values - is this wanted?
*=
 in replace_dns_options() do we really need to copy updown/updown_flags? I =
think they are already set in the clone?



-- 
To view, visit https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2360?usp=3Demail
To unsubscribe, or for help=
 writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3D=
email

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: m=
aster
Gerrit-Change-Id: Ib20f4965f25472f47b98981d54eaf4e2269d7408
Gerrit-Ch=
ange-Number: 2360
Gerrit-PatchSet: 3
Gerrit-Owner: Marco Baffo <marco@mande=
lbit=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerr=
it-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: Antoni=
o Quartulli <antonio@mandelbit=2Ecom>
Gerrit-CC: Heiko Hund <heiko@ist=2Eei=
gentlich=2Enet>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=
=2Enet>
Gerrit-Attention: Marco Baffo <marco@mandelbit=2Ecom>
Gerrit-Attent=
ion: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Thu, 03=
 Dec 2026 21:14:43 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No

--L5SoCkz5JdA=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Marco Baffo=2E </p>
<p>Antonio Quartull=
i has posted comments on this change by Marco Baffo=2E</p><p><a href=3D"htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2360?usp=3Demail">View Change</a></=
p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D=
"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; pad=
ding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-=
bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2360?ta=
b=3Dcomments&amp;usp=3Demail">Patch Set #3:</a> </p><p class=3D"blocks" sty=
le=3D"white-space: pre-wrap; word-wrap: break-word;">the patch per se looks=
 good=2E Still a few questions:</p><ul class=3D"blocks"><li>I am not sure I=
 read this correctly, but what happens when an UPDATE contains just the &qu=
ot;dhcp-option DNS&quot; part? is it processed by the DNS script?</li><li>A=
nother thing I noted: the dns-down script is invoked with the new DNS value=
s - is this wanted?</li><li>in replace_dns_options() do we really need to c=
opy updown/updown_flags? I think they are already set in the clone?</li></u=
l></li></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2360?usp=3Demail">change 2360</a>=2E To unsubscribe, or =
for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2E=
net/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"htt=
p://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=
=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2360?usp=3Demail"/><meta itemprop=3D"nam=
e" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerr=
it-MessageType: comment </div>
<div style=3D"display:none"> Gerrit-Project:=
 openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<=
div style=3D"display:none"> Gerrit-Change-Id: Ib20f4965f25472f47b98981d54ea=
f4e2269d7408 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2360=
 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div style=
=3D"display:none"> Gerrit-Owner: Marco Baffo &lt;marco@mandelbit=2Ecom&gt; =
</div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-=
openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Review=
er: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D=
"display:none"> Gerrit-CC: Antonio Quartulli &lt;antonio@mandelbit=2Ecom&gt=
; </div>
<div style=3D"display:none"> Gerrit-CC: Heiko Hund &lt;heiko@ist=
=2Eeigentlich=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-CC: open=
vpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=
=3D"display:none"> Gerrit-Attention: Marco Baffo &lt;marco@mandelbit=2Ecom&=
gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;=
arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-C=
omment-Date: Thu, 03 Dec 2026 21:14:43 +0000 </div>
<div style=3D"display:n=
one"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Ha=
s-Labels: No </div>

</body></html>
--L5SoCkz5JdA=--


--===============0593706438703280006==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0593706438703280006==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0593706438703280006==--

