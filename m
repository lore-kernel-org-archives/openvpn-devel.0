Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D7AA606A31A
	for <openvpn-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:43:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=luFZZMs9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=CXsKzWxI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=RXMj1mZB;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Q8TDKKcC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+CHjXLe7q8ezTov0DutnWBod7gmRkKxZdT+gbCT4VW8=; b=luFZZMs964yMbyLf51AlHYkImy
	1SE8RwO1Ypxerbjk+iYYqKxRoS5nBgaM9cGexl2EXF4IpOJoiDrnX5mRAih75XBMuC65S3wT7XlFI
	JoFn9wowAkMQJxrmudQrWoz0QPDq8rsosNujgeh1BlRONhlTFkr81NcCxWyQFK0O4qio=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbZkY-000000006mE-3o0P;
	Thu, 10 Dec 2026 08:43:38 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbZkY-000000006m8-1gmA
 for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 08:43:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=M2uFjUV74S/rcjOSsD3CDiBZy3pk19LT5QnoQ2gW584=; b=CXsKzWxIOJFUKZn+99KL42ajRb
 kdsh49IpYc4G0RmghToyEzwEl+TZtPqfMFnoe61JNGtKkwzDuRJ/RmaefJBFIbSj39dyc5o/GryrV
 H+p73b7+ZJueG/XdVFhDNF7Dsx9oxs+wn6qOpVVDD0Elg5Dby9ySbHuwGNiNO/tlDSDo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=M2uFjUV74S/rcjOSsD3CDiBZy3pk19LT5QnoQ2gW584=; b=RXMj1mZB6/wQZ1cgodoHbkFsjV
 OuNbapC9m48ppnKdbwpjnLkpSecz2XI2m4kOl1gaTGBsVzqMvYiIFWdc73LDnXyTx7MKZfpmBnIHv
 uABRlJgLk222Vdbqw6azX83Dqn0s0/anwfkBsjf9PxOiLPN05xxogwWzSVF7rJCbke6g=;
Received: from mail-wm1-f54.google.com ([209.85.128.54])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbZkW-000000006Ll-3pou for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 08:43:38 +0000
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4a5177d78c7so16488975e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 10 Dec 2026 00:43:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796892210; x=1797497010; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=M2uFjUV74S/rcjOSsD3CDiBZy3pk19LT5QnoQ2gW584=;
 b=Q8TDKKcCsTLNMZkK7BVh4sFomVofyBd1zuYoTCmxUdVG4A7XNX29e5zxA5Y/JSG4lG
 UI2zlX79Ohjo6lYLmUFxIso8wnwQ9sI3y1mTury/eRxshvkGvbN7+RgtZhrlR9ZRlvJF
 vYDmyazt8EDLfjLsjB0cRGIEHkPx0s9GHh1CFfMzBCSZJ1m0pXlNivlIj6gKIds5enIh
 3Vs/AXID2VOPoox2ew9mdIg7ItTFdwrFMaSwEzmP7uvhMJGwAkm2uN9HmQpsaxZSURKh
 JiY+uhUQ9/fbHpSMyM4yHu9L5/gdTYMHLkpl1QxUX+l3Gae5/69i+eiudpy042cCm9Ii
 zc7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796892210; x=1797497010;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=M2uFjUV74S/rcjOSsD3CDiBZy3pk19LT5QnoQ2gW584=;
 b=BGQ+jC5u4TZaZwPtD8K9mJCl/e9UTlGBVBibCE/MYlhZYuT9rHjUp0YHYsE/r0kQ0f
 irC5H/WVfMvjpjGdS5HOqblATOi/8aTnpqSjmxr55KROFXzOU7vHX4QGvudu+BC8V6tT
 l0mTApsGTcRQxE1dUHMlj+oO+9bRFpv5vMTfxjypaVBLj9XOvce5hTUyOAX7CXcMB1Et
 CxRq0Bz6AQfVBYx/hdMv2WQSXpQmsyz9ioDnK5MzEFKTxLcNu8QKVU3kIDHgVXahwXbZ
 VsFRtKO3JGL5lTbFKVDXN0CG0fUmjmNycdK1I4kWukXG089fhLRUODmRdGQstiJw1fzf
 3JQg==
X-Forwarded-Encrypted: i=1;
 AL+hErF9kQmQ0L/1k9XONKxWdbVSs5779hi/DLsdsgY9SECoAdBLRdrYsMFWH1o4+4Tn2dCPs1RoF+V/GIGCR/0X@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8WAaoBJktc6fAMS3EUSsBsXW2Kn//DHxOXJ4GgRoPeHmRYrvWP
 TjDo0GZPhSVK04yhAlYuR22B55mGiWUNzfpM8yn7CoaItxABvCemvFCvIz5fiEKEr5260BCPJ9D
 GyoAIArXRc6aifRBBNmQXfo1gbJfR0/WBzJyvKv0lthMgM3/LI3h8k3f0nErcQvbVP43MvtcSzL
 SxH66Q5Q==
X-Gm-Gg: AZFdTZcZX3z9yEpVbXggb1mEirinOGJ4C/5765naSNQ6f5KXCI0LHQo1WiB9iSCy47a
 vew/T5YDCG+pL/90NnRmUio3ObStYg/y2AUiO3WdsijnjMydlmEC4zJoliXYs6iwjP5DxPV1Kx2
 JmWmGQEwkHNiCsMW1U5rNO9yjp2fxl9STL5UF9Rew1UCIB8imogd6Ctz5Z/v2YjZLPaggFmQWjH
 srorif9Aeim8/WrxqFxFD4ys2DdEi1Nr/60S1uVOVONJGMHnQSrJALlC7oCehoiYaRqaKRuHNW3
 +hLSRq01F07oc3FVvwdfBMDFelbrIS0CKSfWj6X1e8eBZeVTWvlTNq4bywknCO3w9pyNkZT1FTR
 +ZEpmE8Rxme4ZuDrP208lQJmlE6jT4GiM8plzv9haWl430h29Qip8E7qg+P1aD+29+FnUTwQ+b2
 j3b/TIp0GvY9hEr4I4n+uU5fa5uB5++vlDcwi36ShJE/U0ZQrhbMUoPNDBgD07FuaV0IQpcBySO
 Bf1ArX5IYifhyx8RR6mOKU94S7YorPDsLwBREUf1bC+7ykQIVXlc2wDl6JdI1g6bcNGKGtQX4b2
 GgB/gGou3GL5q0a8gvJDY6eZecyYJV1ne6k7VWbWxLFMm2UrCxR6GOhLUczKglAqL38u8WnWnKI
 xEQKuvyZ5Gv6qIZZqRr/JmZJ7vxV8WOHA5EyMhcYllcGyV93sL0VevYkpQNHSuFNGlj4xTrMQmJ
 F2mI/Yre92InYadJw=
X-Received: by 2002:a05:600c:8b86:b0:4bb:6f45:2a6d with SMTP id
 5b1f17b1804b1-4bc0ed21f62mr100755895e9.12.1796892210131; 
 Thu, 10 Dec 2026 00:43:30 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1ad22e20sm25352895e9.4.2026.12.10.00.43.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 00:43:29 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 10 Dec 2026 08:43:26 +0000
To: Max Fillinger <max@max-fillinger.net>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d
X-Gerrit-Change-Number: 2416
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2416?usp=email>
X-Gerrit-Commit: 1ad4ac106c22b450f798b9accf7909ed84b243ac
X-Gerrit-Comment-Date: Thu, 10 Dec 2026 08:43:26 +0000
In-Reply-To: <gerrit.1796856616000.Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d@gerrit.openvpn.net>
References: <gerrit.1796856616000.Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2ODU2NjE2MDAwLklhNzgwYjJlMWQzM2Q3MmZlMmZmMzhiY2E2NTYxMTk4ZDI5YzhmNTNkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <cc70ed31ab8bc3f0dc748dcfa715d4e0618d26a1-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbZkW-000000006Ll-3pou
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: Check sscanf return
 values for remote-cert-ku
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
 openvpn-devel@lists.sourceforge.net, max@max-fillinger.net
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============4235984293614846686=="
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4235984293614846686==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="TBKLt4jQ6NM="; charset=UTF-8

--TBKLt4jQ6NM=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Max Fillinger=2E

R=C4=
=83zvan Cojocaru has posted comments on this change by Max Fillinger=2E ( h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demail )

Change subjec=
t: Check sscanf return values for remote-cert-ku
=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review-1

(6 comme=
nts)

Commit Message:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416/comm=
ent/ce4be2a4_21e889e1?usp=3Demail :
PS1, Line 11: remote certificates with =
any (or no) key usage bits=2E Check the sscnaf
Typo: "sscanf"=2E


File src=
/openvpn/options=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416/comm=
ent/e9a587f4_898c90dc?usp=3Demail :
PS1, Line 7401:             int ret =3D=
 sscanf(p[j], "%x", &(options->remote_cert_ku[j - 1]));
`%x` accepts input =
we should probably refuse, or may produce undefined behavior (e=2Eg=2E `123=
456789abcdef`)=2E

Just a note, maybe for a follow-up patch, since this one=
 doesn't introduce it=2E


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416/=
comment/2f572bd2_fa621fc2?usp=3Demail :
PS1, Line 7402:             /* ret =
is the number of succesfully parsed values, so it should be
Typo: "successf=
ully"=2E


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416/comment/41841481=
_ac68746f?usp=3Demail :
PS1, Line 7404:             if (ret !=3D 1 || optio=
ns->remote_cert_ku[j - 1] > 255)
We should probably also handle the `remote=
_cert_ku[0] =3D=3D 0` case (which does pass the current check, but disables=
 the key usage check in ssl_verify=2Ec)=2E


https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2416/comment/d2aa8d7c_bbcc1eb3?usp=3Demail :
PS1, Line 7404:  =
           if (ret !=3D 1 || options->remote_cert_ku[j - 1] > 255)
Would it=
 make sense to replace the `> 255` check (which is not documented) with `(o=
ptions->remote_cert_ku[j - 1] & ~OPENVPN_KU_MASK)`?


https://gerrit=2Eopen=
vpn=2Enet/c/openvpn/+/2416/comment/e8987fb8_d1cfcf3d?usp=3Demail :
PS1, Lin=
e 7406:                 msg(M_FATAL, "Invalid remote-cert-ku: \"%s\"", p[j]=
);
Nit: the rest of the function appears to use the `msg(msglevel, =2E=2E=
=2E); goto err;` idiom=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2E=
net/c/openvpn/+/2416?usp=3Demail
To unsubscribe, or for help writing mail f=
ilters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-M=
essageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Ch=
ange-Id: Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d
Gerrit-Change-Number: 24=
16
Gerrit-PatchSet: 1
Gerrit-Owner: Max Fillinger <max@max-fillinger=2Enet>=

Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer=
: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <op=
envpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Max Fillinger <max=
@max-fillinger=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Comment-Date: Thu, 10 Dec 2026 08:43:26 +0000
Gerrit-HasComm=
ents: Yes
Gerrit-Has-Labels: Yes

--TBKLt4jQ6NM=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Max Fillinger=2E </p>
<p>R=C4=83zvan Co=
jocaru has posted comments on this change by Max Fillinger=2E</p><p>Patch s=
et 1:<span style=3D"border-radius: 3px; display: inline-block; margin: 0 2p=
x; padding: 4px;background-color: #ffd4d4;">Code-Review -1</span></p><p><a =
href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demail">View C=
hange</a></p><p>6 comments:</p><ul style=3D"list-style: none; padding: 0;">=
<li style=3D"margin: 0; padding: 0;"><p>Commit Message:</p><ul style=3D"lis=
t-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><=
p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2416/comment/ce4be2a4_21e889e1?usp=3Demail">Patch Set #1, Line 1=
1:</a> <code style=3D"font-family:monospace,monospace">remote certificates =
with any (or no) key usage bits=2E Check the sscnaf</code></p><p class=3D"b=
locks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Typo: &quot;=
sscanf&quot;=2E</p></li></ul></li><li style=3D"margin: 0; padding: 0;"><p>F=
ile src/openvpn/options=2Ec:</p><ul style=3D"list-style: none; padding: 0;"=
><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4=
px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416/comment/e9a=
587f4_898c90dc?usp=3Demail">Patch Set #1, Line 7401:</a> <code style=3D"fon=
t-family:monospace,monospace">            int ret =3D sscanf(p[j], &quot;%x=
&quot;, &amp;(options-&gt;remote_cert_ku[j - 1]));</code></p><p class=3D"bl=
ocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">`%x` accepts =
input we should probably refuse, or may produce undefined behavior (e=2Eg=
=2E `123456789abcdef`)=2E</p><p class=3D"blocks" style=3D"white-space: pre-=
wrap; word-wrap: break-word;">Just a note, maybe for a follow-up patch, sin=
ce this one doesn&#39;t introduce it=2E</p></li><li style=3D"margin: 0; pad=
ding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2416/comment/2f572bd2_fa621fc2?usp=3Demail">=
Patch Set #1, Line 7402:</a> <code style=3D"font-family:monospace,monospace=
">            /* ret is the number of succesfully parsed values, so it shou=
ld be</code></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wr=
ap: break-word;">Typo: &quot;successfully&quot;=2E</p></li><li style=3D"mar=
gin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416/comment/41841481_ac68746f?us=
p=3Demail">Patch Set #1, Line 7404:</a> <code style=3D"font-family:monospac=
e,monospace">            if (ret !=3D 1 || options-&gt;remote_cert_ku[j - 1=
] &gt; 255)</code></p><p class=3D"blocks" style=3D"white-space: pre-wrap; w=
ord-wrap: break-word;">We should probably also handle the `remote_cert_ku[0=
] =3D=3D 0` case (which does pass the current check, but disables the key u=
sage check in ssl_verify=2Ec)=2E</p></li><li style=3D"margin: 0; padding: 0=
 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2416/comment/d2aa8d7c_bbcc1eb3?usp=3Demail">Patch S=
et #1, Line 7404:</a> <code style=3D"font-family:monospace,monospace">     =
       if (ret !=3D 1 || options-&gt;remote_cert_ku[j - 1] &gt; 255)</code>=
</p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-wo=
rd;">Would it make sense to replace the `&gt; 255` check (which is not docu=
mented) with `(options-&gt;remote_cert_ku[j - 1] &amp; ~OPENVPN_KU_MASK)`?<=
/p></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bo=
ttom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416/comm=
ent/e8987fb8_d1cfcf3d?usp=3Demail">Patch Set #1, Line 7406:</a> <code style=
=3D"font-family:monospace,monospace">                msg(M_FATAL, &quot;Inv=
alid remote-cert-ku: \&quot;%s\&quot;&quot;, p[j]);</code></p><p class=3D"b=
locks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Nit: the res=
t of the function appears to use the `msg(msglevel, =2E=2E=2E); goto err;` =
idiom=2E</p></li></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demail">change 2416</a>=2E To unsubs=
cribe, or for help writing mail filters, visit <a href=3D"https://gerrit=2E=
openvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemt=
ype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action"=
 itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demail"/><meta itempr=
op=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:no=
ne"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"> Gerrit=
-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master=
 </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ia780b2e1d33d72fe2ff=
38bca6561198d29c8f53d </div>
<div style=3D"display:none"> Gerrit-Change-Num=
ber: 2416 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<di=
v style=3D"display:none"> Gerrit-Owner: Max Fillinger &lt;max@max-fillinger=
=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwab=
e &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Ge=
rrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=
=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attenti=
on: Max Fillinger &lt;max@max-fillinger=2Enet&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt=
; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Thu, 10 Dec 2026=
 08:43:26 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes=
 </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</body>=
</html>
--TBKLt4jQ6NM=--


--===============4235984293614846686==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4235984293614846686==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4235984293614846686==--

