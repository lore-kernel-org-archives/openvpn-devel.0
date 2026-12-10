Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C989A606A32E
	for <openvpn-devel@archiver.kernel.org>; Thu, 10 Dec 2026 10:11:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=cm6ucgmd;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=XsI903el;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=AFhB2zQ3;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=EU9IdhuX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qCJjaD3qlZM6Phw77aSI1pQ4CTnAA0G0Fxog82ruRi0=; b=cm6ucgmdllHKWdjIM3ieACC5X/
	BUK5Jd1HGgzXpfLNuu21YVIrVx031cLZouOniFDcAPmhfFv4TSX23cxUdX162S64xlXQxqpVlQIDL
	HQsf5WmFPH8siOeuAplRHGyV5hey8p0CfeFs3zJGUiYMPBGa1h/HeUpK6MURLXu3xVf8=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbb7K-000000005gj-3cBq;
	Thu, 10 Dec 2026 10:11:14 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbb71-000000005gB-1N0s
 for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 10:10:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=2QyByj2Bm5MqXKTv9wF9fYrb5j73w79Yc8g4OPy8NBg=; b=XsI903elfKKvmuGr5o2hcLOfNd
 Lk49SZXMnvMCgHW5xDX3FCi6WqoyL9YdhyGffV/inMqq24CPw4TO5e6xyS6BiWxDsoJ3yrgxaySSk
 qzPPq5A0+PSM3fjypD4kcK79pCD025r51+U/zANnXIcJjCDLAUWz3ZokKa6lacEOnOtM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=2QyByj2Bm5MqXKTv9wF9fYrb5j73w79Yc8g4OPy8NBg=; b=AFhB2zQ3EwJfUpjKUTYZkXWRF9
 FYQJOyiZBOZ8jdOOAMSqoSwoFZxmHDRfdKxDNN5MCM29LSTmCcbfaZzXDdkkoM20m/kNK3nN7p67r
 1Lk+hGiNeuf6gc8Bj99QUA6dQ+p7B705ve5Q+h8DjN1jV13PFID5iinVCgcNDW1LHCk8=;
Received: from mail-wm1-f44.google.com ([209.85.128.44])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbb6o-000000002Or-0F4O for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 10:10:44 +0000
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bc1e2f1082so2763875e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 10 Dec 2026 02:10:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796897435; x=1797502235; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=2QyByj2Bm5MqXKTv9wF9fYrb5j73w79Yc8g4OPy8NBg=;
 b=EU9IdhuXNe29U6bRZLR5Izbx5ndh/+xr81cmXXp4iymutKMaaNSg3QRCWYsVlxNoaY
 A+r1STYS0xBN0KCU70n/AjFUiD0A5LJfzSY2SNrzYUuFZHd6DYi4O3jmfqRIGa0RwhID
 aizO9zoZ+0Ts1p74xBtHleI7Hoynq/22rjDkJd2sik9Ds/wGaNwvbWs9UJx8tPJH6PWe
 jzud+tnxS/mjfRBfYcxnTLoeX3Z6C/7MLKfOA4Aipgbkc1dPtbUh0AZpKHmgcksUxpFF
 T1Er1XUxhINGQn9oyB58xWe6u0bafJDfsnILYxq/5iNWgA7Lr1Lg6SVnP0+ggRQgANge
 CnRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796897435; x=1797502235;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=2QyByj2Bm5MqXKTv9wF9fYrb5j73w79Yc8g4OPy8NBg=;
 b=fDIgYQ1EllGQQivJNU9e3vw3agsQQkjGECP/QYy62y1S+b1+yIUpRB6nwkNhRJE2GZ
 0MqmMzvxwIfdh59C656UDr8EcOhbJmo1aO0QraoGaOmNPfQuDUKyvKH2YaOCLHgjQ3BJ
 GPyAiiRJgnJ1Nu6PgXwtIq7qbTaYsePIQgaiViJvQfPayxELm1y8GVHfwC/Tt2/IF+eg
 o8AhFt+ZkJ7t6ji/mgWObsjmhO+RzN7uePdEkBkd2Abqo856PmaBrXubf5TnxXOxsQ73
 EZxyvaHOigVOEABUajootYgQyDQn8NN5kiGCl6wKvaystJZXXwNbwlh+VRYkW06cU9FZ
 D1OA==
X-Forwarded-Encrypted: i=1;
 AL+hErHV2P8TGKZv80SqMShVnUD445moxK4Il5eKjFR5KR45snWs7W9aaL50QBK4uu1iGmBfc1902ZDGbBMlnmRu@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/uBQ6qgH7P9viimY22N/hK6mjMsjfYf2UqKFfqvECzyPs9tCDJ
 U+BJj1eD7P38Q6qa9Q00GnDbaiR1xaPY+DpB6gUyKxjA+5dFxs+kKbnjkvnOEYzjJY/CRrM6DMJ
 0mjtc/NQTWEW6C+aXV16v0H2wJr28D2M4tnj011j31RkuTOfnohHD7LQdd63NsqQN7gZLEnjVQA
 XXD5bnQA==
X-Gm-Gg: AZFdTZdJqe6gNjz3lpO93fELo+ESUcrYnGzOa2F548LKo6yCEdWTQAV0CVxOMif6NH9
 aTUU9XheNNuzjle14WhBXVgAi/+mlw3IcU+vlJr8uLldOl9CR7d7lSQXR/k7LXR71pxVF/KILY4
 JoHJO/GcrpjOJfBP5H6Be9KIv6NfiH5/wI+EjDhxshY8O+mHJWAqQ10V2efqHKjvrJ2vvIaWGmO
 YhkYnBTsCeVSdM5srZxPsphW/+jxYcGixIUg0sHVC+Ib9u+aYLOvWCk0uZv/03F4tJaXYduIvS7
 6v4MQ/4HIBHz+2DdzM/+MBw49/PhHZ3ACDEFqTfyaKM1BGDIF6iGvR2xuJXl/H0nO01sWtVJLf6
 4KHQAVQ9d4COnhsvxTKY1dgIXUJtQsxR3YI/fAlzkJO9YUOCr/eLC+TdcOIN0CC04ly7uKinNu2
 kKHEQTZRk+VKsgtpEzIKRWRMRUYoXXRvaqVfiRIxCBquYZNquyIT4ona2cBjmUOBMElMuChHGdH
 pQ4tdX+6bNtqtL0YdWE0sgOIMYrBJHra3K8Liw/PK9i3JAjdTr94BUghcvc2sBBRTURwSzAuRmH
 pc6odEUSCkZl1Q1POYyF7zSvFRBtabRN83lfiNcYJWvIc5bSnhG3vR+LaUmo5kNFJnh0Chllsw7
 uNWn/WodGabqO6Pi2fgxmpITdrpMBsjkbnREPG9yuKDV4jH60LCK47N0FF/4ax076GYbh7oa9GD
 S4SrExQC8GVwi0Qkc=
X-Received: by 2002:a05:600c:3553:b0:4b7:6b96:e431 with SMTP id
 5b1f17b1804b1-4bc0ed2841dmr112472815e9.28.1796897435012; 
 Thu, 10 Dec 2026 02:10:35 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029006a91sm11286511f8f.35.2026.12.10.02.10.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 02:10:33 -0800 (PST)
X-Google-Original-From: "Steffan Karger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 10 Dec 2026 10:10:31 +0000
To: Lev Stipakov <lstipakov@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 29
X-Gerrit-Change-Id: I55da68cc341bcfc707fd34ca2f84ff9b6a55501f
X-Gerrit-Change-Number: 1746
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1746?usp=email>
X-Gerrit-Commit: 080602edd260798fee1a379a6b1bd535a23c1b81
X-Gerrit-Comment-Date: Thu, 10 Dec 2026 10:10:31 +0000
In-Reply-To: <gerrit.1782719911000.I55da68cc341bcfc707fd34ca2f84ff9b6a55501f@gerrit.openvpn.net>
References: <gerrit.1782719911000.I55da68cc341bcfc707fd34ca2f84ff9b6a55501f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkk1NWRhNjhjYzM0MWJjZmM3MDdmZDM0Y2EyZjg0ZmY5YjZhNTU1MDFmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <7b2a5900b0b30c7df46fec9f58713892cde42bac-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbb6o-000000002Or-0F4O
Subject: [Openvpn-devel] [L] Change in openvpn[master]: probe: Add
 probe-result ranking for server selection
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Steffan Karger \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: steffan@karger.me, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com, lstipakov@gmail.com
Cc: "Steffan Karger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7646481562904461038=="
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7646481562904461038==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="4qr/Vl4vR/0="; charset=UTF-8

--4qr/Vl4vR/0=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Lev Stipakov, Ralf Lici=
=2E

Steffan Karger has posted comments on this change by Lev Stipakov=2E (=
 https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1746?usp=3Demail )

Change subj=
ect: probe: Add probe-result ranking for server selection
=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 29: Code-Review-1=


(9 comments)

Patchset:

PS29: 
Mostly looks good=2E Some small nits on c=
ode and comments, but also one where I think the implementation deviates fr=
om the spec=2E


File src/openvpn/probe=2Eh:

https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/1746/comment/a7a86872_117cadaf?usp=3Demail :
PS29, Line 224: =
    int index;
`probe_result_compare` says you want determinism=2E That req=
uires index to be unique=2E Maybe good to document?


https://gerrit=2Eopen=
vpn=2Enet/c/openvpn/+/1746/comment/172ac311_2e3adafc?usp=3Demail :
PS29, Li=
ne 228: };
Turn the comments on struct probe_result into doxygen, like the =
rest?


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1746/comment/3851efc3_95=
07718d?usp=3Demail :
PS29, Line 250:  *                       and the weigh=
ted ordering is deterministically testable
Brevity: the motivation for inje=
cting the RNG is not needed in the interface spec, and is already explained=
 in the commit message=2E


File src/openvpn/probe=2Ec:

https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/1746/comment/bc910092_c3e12810?usp=3Demail :
PS29,=
 Line 176: 
Nothing external calls this (neither code nor tests)=2E Make is=
 static?

Also, if you make it return unsigned int, the only caller below d=
oesn't need the cast anymore=2E


https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/1746/comment/53bd8b31_fd44470b?usp=3Demail :
PS29, Line 180:  * current (=
RTT-sorted) order is kept=2E */
The code is right, but this isn't RFC 2782:=
 that gives weight-0 entries a small chance to be picked, while this code a=
lways puts them last (like Arne's spec wants)=2E

Please cite the spec sect=
ion instead (also for the other DNS-SRV / RFC 2782 references in code and c=
ommit message)=2E


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1746/comment=
/a19393d3_9ee11a95?usp=3Demail :
PS29, Line 186:         long sum =3D 0;
I =
think you intended to make this 64-bit wide? But long may be 32 bits on som=
e platforms, most notably Windows=2E Consider using int64_t instead (and us=
ing these explicit types in general to avoid having to think about it)=2E

=

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1746/comment/c8dc183c_84dbbf50?=
usp=3Demail :
PS29, Line 230:     const unsigned int margin =3D (unsigned i=
nt)probe_effective_margin(&run[0], client_margin);
The spec says "If severa=
l remotes tie for the lowest RTT and announce different max_latency_diff va=
lues, the smallest of those values applies, so that the candidate group doe=
s not depend on the order in which the remotes were configured or resolved"=


But run[0] here is whichever has the lowest index, so the band does depen=
d on configured order=2E

Please take the minimum max_latency_diff over the=
 prefix with rtt_ms =3D=3D run[0]=2Ertt_ms, and add a test that ranks the s=
ame set in both input orders=2E

Example: A and B both answer at 20 ms, A a=
dvertises 50 and B advertises 0, and C answers at 40 ms=2E With A configure=
d first, C is a candidate=2E Swap A and B in the config and C isn't=2E


Fi=
le tests/unit_tests/openvpn/test_probe=2Ec:

https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/1746/comment/edb9180d_5df9d28d?usp=3Demail :
PS29, Line 798:  =
* the weighted selection=2E */
This states the rule backwards=2E A server c=
an't widen "its own" band; only the fastest remote's value counts, which is=
 exactly what test_rank_slower_servers_margin_has_no_effect checks=2E The t=
est itself is right (index 0 is the fastest and advertises 200)=2E Please r=
eword, e=2Eg=2E "The fastest remote's advertised max_latency_diff admits sl=
ower remotes into the weighted draw=2E"



-- 
To view, visit https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/1746?usp=3Demail
To unsubscribe, or for help =
writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3De=
mail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: ma=
ster
Gerrit-Change-Id: I55da68cc341bcfc707fd34ca2f84ff9b6a55501f
Gerrit-Cha=
nge-Number: 1746
Gerrit-PatchSet: 29
Gerrit-Owner: Lev Stipakov <lstipakov@=
gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Ger=
rit-Reviewer: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Reviewer: Steffan Kar=
ger <steffan@karger=2Eme>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Es=
ourceforge=2Enet>
Gerrit-Attention: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit=
-Attention: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Attention: Arne Sch=
wabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Thu, 10 Dec 2026 10:=
10:31 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: Yes

--4qr/Vl4vR/0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Lev Stipakov, Ralf Lici=2E </p>
<p>Stef=
fan Karger has posted comments on this change by Lev Stipakov=2E</p><p>Patc=
h set 29:<span style=3D"border-radius: 3px; display: inline-block; margin: =
0 2px; padding: 4px;background-color: #ffd4d4;">Code-Review -1</span></p><p=
><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1746?usp=3Demail">Vi=
ew Change</a></p><p>9 comments:</p><ul style=3D"list-style: none; padding: =
0;"><li style=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-=
style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p =
style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/1746?tab=3Dcomments&amp;usp=3Demail">Patch Set #29:</a> </p><p cla=
ss=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Mostl=
y looks good=2E Some small nits on code and comments, but also one where I =
think the implementation deviates from the spec=2E</p></li></ul></li><li st=
yle=3D"margin: 0; padding: 0;"><p>File src/openvpn/probe=2Eh:</p><ul style=
=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 1=
6px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/1746/comment/a7a86872_117cadaf?usp=3Demail">Patch Set #2=
9, Line 224:</a> <code style=3D"font-family:monospace,monospace">    int in=
dex;</code></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wra=
p: break-word;">`probe_result_compare` says you want determinism=2E That re=
quires index to be unique=2E Maybe good to document?</p></li><li style=3D"m=
argin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1746/comment/172ac311_2e3adafc?=
usp=3Demail">Patch Set #29, Line 228:</a> <code style=3D"font-family:monosp=
ace,monospace">};</code></p><p class=3D"blocks" style=3D"white-space: pre-w=
rap; word-wrap: break-word;">Turn the comments on struct probe_result into =
doxygen, like the rest?</p></li><li style=3D"margin: 0; padding: 0 0 0 16px=
;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/1746/comment/3851efc3_9507718d?usp=3Demail">Patch Set #29, L=
ine 250:</a> <code style=3D"font-family:monospace,monospace"> *            =
           and the weighted ordering is deterministically testable</code></=
p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word=
;">Brevity: the motivation for injecting the RNG is not needed in the inter=
face spec, and is already explained in the commit message=2E</p></li></ul><=
/li><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/probe=2Ec:</p>=
<ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding=
: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/1746/comment/bc910092_c3e12810?usp=3Demail">Pa=
tch Set #29, Line 176:</a> <code style=3D"font-family:monospace,monospace">=
</code></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: b=
reak-word;">Nothing external calls this (neither code nor tests)=2E Make is=
 static?</p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: =
break-word;">Also, if you make it return unsigned int, the only caller belo=
w doesn&#39;t need the cast anymore=2E</p></li><li style=3D"margin: 0; padd=
ing: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/1746/comment/53bd8b31_fd44470b?usp=3Demail">P=
atch Set #29, Line 180:</a> <code style=3D"font-family:monospace,monospace"=
> * current (RTT-sorted) order is kept=2E */</code></p><p class=3D"blocks" =
style=3D"white-space: pre-wrap; word-wrap: break-word;">The code is right, =
but this isn&#39;t RFC 2782: that gives weight-0 entries a small chance to =
be picked, while this code always puts them last (like Arne&#39;s spec want=
s)=2E</p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: bre=
ak-word;">Please cite the spec section instead (also for the other DNS-SRV =
/ RFC 2782 references in code and commit message)=2E</p></li><li style=3D"m=
argin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1746/comment/a19393d3_9ee11a95?=
usp=3Demail">Patch Set #29, Line 186:</a> <code style=3D"font-family:monosp=
ace,monospace">        long sum =3D 0;</code></p><p class=3D"blocks" style=
=3D"white-space: pre-wrap; word-wrap: break-word;">I think you intended to =
make this 64-bit wide? But long may be 32 bits on some platforms, most nota=
bly Windows=2E Consider using int64_t instead (and using these explicit typ=
es in general to avoid having to think about it)=2E</p></li><li style=3D"ma=
rgin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"=
https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1746/comment/c8dc183c_84dbbf50?u=
sp=3Demail">Patch Set #29, Line 230:</a> <code style=3D"font-family:monospa=
ce,monospace">    const unsigned int margin =3D (unsigned int)probe_effecti=
ve_margin(&amp;run[0], client_margin);</code></p><p class=3D"blocks" style=
=3D"white-space: pre-wrap; word-wrap: break-word;">The spec says &quot;If s=
everal remotes tie for the lowest RTT and announce different max_latency_di=
ff values, the smallest of those values applies, so that the candidate grou=
p does not depend on the order in which the remotes were configured or reso=
lved&quot;</p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap=
: break-word;">But run[0] here is whichever has the lowest index, so the ba=
nd does depend on configured order=2E</p><p class=3D"blocks" style=3D"white=
-space: pre-wrap; word-wrap: break-word;">Please take the minimum max_laten=
cy_diff over the prefix with rtt_ms =3D=3D run[0]=2Ertt_ms, and add a test =
that ranks the same set in both input orders=2E</p><p class=3D"blocks" styl=
e=3D"white-space: pre-wrap; word-wrap: break-word;">Example: A and B both a=
nswer at 20 ms, A advertises 50 and B advertises 0, and C answers at 40 ms=
=2E With A configured first, C is a candidate=2E Swap A and B in the config=
 and C isn&#39;t=2E</p></li></ul></li><li style=3D"margin: 0; padding: 0;">=
<p>File tests/unit_tests/openvpn/test_probe=2Ec:</p><ul style=3D"list-style=
: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=
=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/1746/comment/edb9180d_5df9d28d?usp=3Demail">Patch Set #29, Line 798:</a=
> <code style=3D"font-family:monospace,monospace"> * the weighted selection=
=2E */</code></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-w=
rap: break-word;">This states the rule backwards=2E A server can&#39;t wide=
n &quot;its own&quot; band; only the fastest remote&#39;s value counts, whi=
ch is exactly what test_rank_slower_servers_margin_has_no_effect checks=2E =
The test itself is right (index 0 is the fastest and advertises 200)=2E Ple=
ase reword, e=2Eg=2E &quot;The fastest remote&#39;s advertised max_latency_=
diff admits slower remotes into the weighted draw=2E&quot;</p></li></ul></l=
i></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/1746?usp=3Demail">change 1746</a>=2E To unsubscribe, or for help writin=
g mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?us=
p=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eor=
g/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schem=
a=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/1746?usp=3Demail"/><meta itemprop=3D"name" content=3D"Vi=
ew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: =
comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
=
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"dis=
play:none"> Gerrit-Change-Id: I55da68cc341bcfc707fd34ca2f84ff9b6a55501f </d=
iv>
<div style=3D"display:none"> Gerrit-Change-Number: 1746 </div>
<div sty=
le=3D"display:none"> Gerrit-PatchSet: 29 </div>
<div style=3D"display:none"=
> Gerrit-Owner: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Ralf Lici &=
lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Revi=
ewer: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2E=
net&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Ralf Lici &lt=
;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attent=
ion: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; =
</div>
<div style=3D"display:none"> Gerrit-Comment-Date: Thu, 10 Dec 2026 1=
0:10:31 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes <=
/div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</body></=
html>
--4qr/Vl4vR/0=--


--===============7646481562904461038==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7646481562904461038==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7646481562904461038==--

