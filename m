Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9013606A31A
	for <openvpn-devel@archiver.kernel.org>; Thu, 10 Dec 2026 10:59:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=J8oyZX09;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=QDxp28Cb;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=lbfrvY1y;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=WbNqurcc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oIiZjUJFF/SU8mBZkktQvHhu8SW87wcPaXTShRcly4k=; b=J8oyZX09OU7YIt21WyeWoyQk8P
	AZcx0s01Fm5o+8WqyQnsu1kim0jaIAff3wJeYy/O8aXzB0B1epAEN3IfvlYACnD9jieIshWarorlm
	vNUO9f9LMcI7et4qG9sMBqA1ej/itWuPylcz2r/9e4Xb98Z+Uqxg9eGBBGS+fCM7Xweo=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbbsC-000000006eI-3nLj;
	Thu, 10 Dec 2026 10:59:40 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbbsB-000000006eB-2QBq
 for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 10:59:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+AnWL5pI8mWWQO10dRmVEsR5aK/T9fHXGn+/TeTQJNI=; b=QDxp28CbuQgxzC5qVIphTRDB2p
 Q9YSt4aGU26oesVRUCwIGv7orzKU721vqJnz58Y0VATkLFHBDU+mC7M9WzG5qGpV5+v9CBHjsc468
 DLEhqU4d48Z0N4plP5Z0PEjTfpLuEz5K9YYFoE4V4HmjR1DWJoCZAykQRvSAmqo8Ruyk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+AnWL5pI8mWWQO10dRmVEsR5aK/T9fHXGn+/TeTQJNI=; b=lbfrvY1yEyb2CKIlgmhosYZuvM
 BBuTbIOc6ZHHTq6bBtUd+Ce445ATXE5furIdYADK9ZGLXxTZE8q1anJsngk+WHDwRv4+uCea9TeD0
 tOoJ2EY9rC7I1LbxS9lSbmvL1zR18IDq1o3lLShquf34r2ibglL8YGW2rk3R8I4Y/wfE=;
Received: from mail-wr1-f43.google.com ([209.85.221.43])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbbsA-000000003of-0qlX for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 10:59:39 +0000
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-498f5fa4f70so411312f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 10 Dec 2026 02:59:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796900372; x=1797505172; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=+AnWL5pI8mWWQO10dRmVEsR5aK/T9fHXGn+/TeTQJNI=;
 b=WbNqurccof7K5hE7acZT1eQ5sfKCh7RkoYuUeQQa3Q2vTuVXZJpEtOaVyaJwAaYyX+
 4JolhnNbLmiwnorFShuY269EeqFwqb5JEWYMlQbyyRWBdMp2eAClwepbtQU0g/ZXi76/
 Wr/89ArR4v6AwbqovMHCvBhjhkG7OJevZXaWBaClsnnUzpCqQGzqcMkX5vzphJdHnYbr
 xmAhsJv0edUqLuAAv5ZTtAZXbT36K5H98tPVNg/oGsrHqwxV2YLrgDb57NF7XTN8ZeLC
 tF1PC53zltBIyk713ozJ6/VoOhWatvBgXTXlCVXAAGDSALVr19oqTciumbporJzCxvxt
 eEFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796900372; x=1797505172;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=+AnWL5pI8mWWQO10dRmVEsR5aK/T9fHXGn+/TeTQJNI=;
 b=Kyjy4Bq2zzXvUUzxgX2YX6Fi3LRcoZJ1DQWrXU8pFVfOb/InyCf8HLQnebrJDTu9V6
 U4SGs865IQPLAIYmjXaOLcADzVJMp9hsnQ6c5nAgLihnVXwJmDFZoS/ZqzDr7qhDeG1D
 11F/OcdcMVNEf5FQQcIFLGemr7MhJawh5mskoLfKwF4quhWvKeQVLGF3pEOe2Ku/CxkJ
 UiWsoPJMtGKcc6tt3plQp8NvH59Ob5uCIUdmSKolCZqTNSISOo+nsO7fwoSBJSVveeWx
 7EYX0gk/PWvOhBDH4Aw14CGiJJTf+7ABhKn2Qf8erXmhUECLbJj/zHdBw5mA6O4QRbmh
 TTYw==
X-Forwarded-Encrypted: i=1;
 AL+hErE7eBILvqKiLyJcYwVMaatfbReyHVgyuhIQeC3olOPMLhxPvDVMQXGEzksy+TsiZB9l+K/Ba+nVmxH6ReRu@lists.sourceforge.net
X-Gm-Message-State: AB4q+uG711Fxd5TczGEjggBQE4v4w1u8krK5DZElRC4/0CSODHpAzlT3
 jrUtutOEyqyxWtew0Vz0JI8RXePBOPFDY7JcY+PT154As/obc6KH7S+LhjiFB/7xSkPFcTD9ELw
 EyPTCxe9D94ApuZl+AQ+6JE2t6yrA53MQIsH7NUElB+leoPfnUNAR8HfXHpjkx1ivOgoW
X-Gm-Gg: AZFdTZcGB2EpCUw3AwSl7jMthQM3g1b6A+1ufZYvo0j/fJ7R604/M38lIv6JmVywjx4
 Hno093Um489QCySeYngl+Q9uDrZ0FYv3rjmZ+hWSOw/zF6dWmqt8v5T0Dt1yQRXqB6ylzdZYtat
 f80FgxGfBXvBd3w0hotm8M9nGCn5Mvef+IWkF/8ktfGR+of+da+LuDPYcVE7e3fVnTe9pQZ8bEj
 tZQZMbCehsJBttIo3uYzsmGzVVxUWjrlHNiBR7Xpti0MdXaBeZPB9ktDyDn3WwJYCAbtImigeS0
 8zv31ymafSJgPmzvGKJdwmVmbZVqxzYVW/Woev7MkRFY6juKF7aRzR9FPEcFoV4yJU+j9++oo/R
 zHnyHy8KtLubdGy+7NC5CxLIDZXJgyjaJ+pl2brxktAawnV6eNQldeUUWe1CsVOg+0XpW2yvPRb
 U+z1Eia4j07aWiiBeHfcGgm8X6LBNYT9o8kL6ZSb3CLiDjl7r/MjTxcE7HgMEjbbRPZGHLyQaeJ
 qTNFzpbZWVLIjDQn1NnpMIbMC9r+BPJ6j7O5xyrMs11jUbQP8l1on+Mx2lqa8tonlzLELPY3UsS
 yAxW4+LYblZy7IDRyD6YShPbdVwDy3YWTRKgbgTS4Zq0Q6XAVi0lK6JvCGNE5vZ6wHRZPhd1wzw
 75kJZdi8lLEu58IUh5bbIYk9bg/RjQGJXjgfWX3CHZMu5FAAJEzpHutJENWFdV8WPxC+xeJhpBn
 H/aB8xw2rtDpMUAcs=
X-Received: by 2002:a05:6000:2906:b0:49d:7e8c:e8a2 with SMTP id
 ffacd0b85a97d-4e048983f12mr8875100f8f.33.1796900371183; 
 Thu, 10 Dec 2026 02:59:31 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e02885b26bsm11967254f8f.28.2026.12.10.02.59.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 02:59:30 -0800 (PST)
X-Google-Original-From: "Steffan Karger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 10 Dec 2026 10:59:28 +0000
To: Lev Stipakov <lstipakov@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 33
X-Gerrit-Change-Id: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2
X-Gerrit-Change-Number: 1747
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1747?usp=email>
X-Gerrit-Commit: c6a2458434412c6f8f5544a92252033574a6460c
X-Gerrit-Comment-Date: Thu, 10 Dec 2026 10:59:28 +0000
In-Reply-To: <gerrit.1782719911000.I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2@gerrit.openvpn.net>
References: <gerrit.1782719911000.I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkk1YTdlOWUxM2I5Zjk1NDhiN2ZmNzE3ZGFhZTJiNGE5Y2RlM2MwNmYyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <bfad660b1d9055692e46399b2288ed6a21bfcad5-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbbsA-000000003of-0qlX
Subject: [Openvpn-devel] [L] Change in openvpn[master]: probe: Add
 --server-probe to order client remotes by probe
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
Content-Type: multipart/mixed; boundary="===============4331556452319284288=="
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4331556452319284288==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="O7MlQ5MyEqQ="; charset=UTF-8

--O7MlQ5MyEqQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Lev Stipakov, Ralf Lici=
=2E

Steffan Karger has posted comments on this change by Lev Stipakov=2E (=
 https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail )

Change subj=
ect: probe: Add --server-probe to order client remotes by probe
=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 33: Code-Re=
view-1

(4 comments)

Patchset:

PS33: 
Some things I noticed, which you ca=
n maybe take along in the split you said you are doing on IRC=2E


File src=
/openvpn/probe_client=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747=
/comment/f0ec9941_5403fb70?usp=3Demail :
PS33, Line 217:     if (!probe_bui=
ld(run, run->id_base + (uint64_t)run->n_sends, &probe)
The spec says reques=
t_id must be (secure) random, because it protects against spoofed replies=
=2E This counting allows someone who observes one probe to predict the valu=
es of the next ones=2E Make sure to get fresh random each time=2E


https:/=
/gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/4266b814_06dc9a71?usp=3Dem=
ail :
PS33, Line 501:             uint8_t data[256];
Magic value=2E This tr=
uncates longer TLV sequences, but the spec says we must tolerate them to be=
 able to extend the mechanism in the future=2E I guess this should be TLS_C=
HANNEL_BUF_SIZE? And drop anything that might be longer because we don't no=
w how to interpret that=2E


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/174=
7/comment/fde742c0_1bc02313?usp=3Demail :
PS33, Line 739:         =2Eflags =
=3D 0,
If I understand the code correctly, this patch never continues a han=
dshake from the reply, so it's probing only and should set PROBE_REQUEST_FL=
AG_PROBE_ONLY=2E

(With probe_only=3D0, the reply table in the spec says co=
nnect_lifetime=3D0 means "Server refuses connection", and our server always=
 replies with 0=2E But the client implementation considers it reachable, an=
d never looks at connect_lifetime at all=2E)



-- 
To view, visit https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail
To unsubscribe, or for =
help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?us=
p=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branc=
h: master
Gerrit-Change-Id: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2
Gerri=
t-Change-Number: 1747
Gerrit-PatchSet: 33
Gerrit-Owner: Lev Stipakov <lstip=
akov@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg=
>
Gerrit-Reviewer: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Reviewer: Steffa=
n Karger <steffan@karger=2Eme>
Gerrit-CC: openvpn-devel <openvpn-devel@list=
s=2Esourceforge=2Enet>
Gerrit-Attention: Ralf Lici <ralf@mandelbit=2Ecom>
G=
errit-Attention: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Attention: Arn=
e Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Thu, 10 Dec 202=
6 10:59:28 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: Yes

--O7MlQ5MyEqQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Lev Stipakov, Ralf Lici=2E </p>
<p>Stef=
fan Karger has posted comments on this change by Lev Stipakov=2E</p><p>Patc=
h set 33:<span style=3D"border-radius: 3px; display: inline-block; margin: =
0 2px; padding: 4px;background-color: #ffd4d4;">Code-Review -1</span></p><p=
><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail">Vi=
ew Change</a></p><p>4 comments:</p><ul style=3D"list-style: none; padding: =
0;"><li style=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-=
style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p =
style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/1747?tab=3Dcomments&amp;usp=3Demail">Patch Set #33:</a> </p><p cla=
ss=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Some =
things I noticed, which you can maybe take along in the split you said you =
are doing on IRC=2E</p></li></ul></li><li style=3D"margin: 0; padding: 0;">=
<p>File src/openvpn/probe_client=2Ec:</p><ul style=3D"list-style: none; pad=
ding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-=
bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/co=
mment/f0ec9941_5403fb70?usp=3Demail">Patch Set #33, Line 217:</a> <code sty=
le=3D"font-family:monospace,monospace">    if (!probe_build(run, run-&gt;id=
_base + (uint64_t)run-&gt;n_sends, &amp;probe)</code></p><p class=3D"blocks=
" style=3D"white-space: pre-wrap; word-wrap: break-word;">The spec says req=
uest_id must be (secure) random, because it protects against spoofed replie=
s=2E This counting allows someone who observes one probe to predict the val=
ues of the next ones=2E Make sure to get fresh random each time=2E</p></li>=
<li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4p=
x;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/4266=
b814_06dc9a71?usp=3Demail">Patch Set #33, Line 501:</a> <code style=3D"font=
-family:monospace,monospace">            uint8_t data[256];</code></p><p cl=
ass=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Magi=
c value=2E This truncates longer TLV sequences, but the spec says we must t=
olerate them to be able to extend the mechanism in the future=2E I guess th=
is should be TLS_CHANNEL_BUF_SIZE? And drop anything that might be longer b=
ecause we don&#39;t now how to interpret that=2E</p></li><li style=3D"margi=
n: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/fde742c0_1bc02313?usp=
=3Demail">Patch Set #33, Line 739:</a> <code style=3D"font-family:monospace=
,monospace">        =2Eflags =3D 0,</code></p><p class=3D"blocks" style=3D"=
white-space: pre-wrap; word-wrap: break-word;">If I understand the code cor=
rectly, this patch never continues a handshake from the reply, so it&#39;s =
probing only and should set PROBE_REQUEST_FLAG_PROBE_ONLY=2E</p><p class=3D=
"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">(With prob=
e_only=3D0, the reply table in the spec says connect_lifetime=3D0 means &qu=
ot;Server refuses connection&quot;, and our server always replies with 0=2E=
 But the client implementation considers it reachable, and never looks at c=
onnect_lifetime at all=2E)</p></li></ul></li></ul><p>To view, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail">change 174=
7</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D=
"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><d=
iv itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope i=
temprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itempr=
op=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Dem=
ail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div s=
tyle=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"dis=
play:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Ger=
rit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I5=
a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2 </div>
<div style=3D"display:none">=
 Gerrit-Change-Number: 1747 </div>
<div style=3D"display:none"> Gerrit-Patc=
hSet: 33 </div>
<div style=3D"display:none"> Gerrit-Owner: Lev Stipakov &lt=
;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Revie=
wer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-Reviewer: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div=
>
<div style=3D"display:none"> Gerrit-Reviewer: Steffan Karger &lt;steffan@=
karger=2Eme&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-deve=
l &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Attention: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
=
<div style=3D"display:none"> Gerrit-Attention: Lev Stipakov &lt;lstipakov@g=
mail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne S=
chwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none=
"> Gerrit-Comment-Date: Thu, 10 Dec 2026 10:59:28 +0000 </div>
<div style=
=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:non=
e"> Gerrit-Has-Labels: Yes </div>

</body></html>
--O7MlQ5MyEqQ=--


--===============4331556452319284288==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4331556452319284288==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4331556452319284288==--

