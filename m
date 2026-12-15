Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D2C606A327
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 18:12:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=byGDnVJT;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=U4NYVaEI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=IdQ+B2QL;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=KQ5rpI7E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QnrW9UyBZBnyrLlSsc6MgNFVkdiGem+oMhrbkYdiKG0=; b=byGDnVJT7xI4dQFzxAWuHWNMuO
	U87B1E7r2O1mi9vFpLIjj8wjjkyecLZABbnP5wLRyJHIvohZ8Mbf+K0PBxXYaNr+QeOwBzGsb8/Ay
	vCrm4SJsik8FlSeJbCaAlDt4DxjQKmCMdhmZsOROuXnNPNJORAN+7jFMfGkEIJ2VCfKc=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdX0Y-000000003xv-34QH;
	Tue, 15 Dec 2026 18:12:14 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdX0X-000000003xi-39MY
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 18:12:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=CzrJYjBY0lJ9wSI8ttIr3QnTouanY2sLH5jHR+KWhCc=; b=U4NYVaEI4V9wkJ89hSVpCLzQ2Q
 F2yz2fdhYxKb+RZnljZ4WdsO+6unBD+/Z4k2B4pAm0rZT7bdFaLudYDbx4i9RRWp8m0zBdr6HK9DE
 UzALkwrUZu7Tz8aDfCAK1JOG7h659m/xOi9Y/nXXP3xbt4bZY2C+jaQGVyLeo0YVwYN8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=CzrJYjBY0lJ9wSI8ttIr3QnTouanY2sLH5jHR+KWhCc=; b=IdQ+B2QLHBgzAYuQ7C97rFsaYy
 3RZVgygB6kyKN+awN7Wj8XM4ELE+n/6PGZaOF7EmUIDqSniTcQlNUe2EB94rzZ/7YmVaI9S3M3E2m
 ie578zsMYJLyOPskL4Gp7EWT5kcvS2Bw0c9bkY8wCuHbcOP+w8QVtqH3OM3G+bfWM7uo=;
Received: from mail-wm1-f44.google.com ([209.85.128.44])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdX0W-000000002D2-1Nx9 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 18:12:13 +0000
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-49d05d51553so8377395e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 10:12:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797358326; x=1797963126; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=CzrJYjBY0lJ9wSI8ttIr3QnTouanY2sLH5jHR+KWhCc=;
 b=KQ5rpI7E2pWP+63xw1F0j/f/3fY9jOnzHQGMEgrq/+j1e8TpdM1nsEqXZG6bmwuqsU
 v4Uea51zvAD4HNI9zBQYK3TrXCTkLbNkD/C9k3BY33rZ76zySx5hSds6soWrbitllzc1
 NHbWPXfOj4gQa6DDC7kqzU7JoF+aNXORstisHWn3ILP+NJ/mJAK+33uI5l5lEh7Aywho
 /YRYQPuYEpu5Rpo34mpx9yYCs+ub9GW2sKEUfTRh96ILO0vXZiCIum5ILfojlwE/DdZn
 ZgoLpfzCdCb3iHM+VSKtbzlZWUOBhqQAXMOYa+WfaEET/5fWr9ynTafyEF4rXBijX10X
 G6KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797358326; x=1797963126;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=CzrJYjBY0lJ9wSI8ttIr3QnTouanY2sLH5jHR+KWhCc=;
 b=VTPPEg0NCnn9wWS1yfZ21rJjl8Mk+BtbBzKG2M+wPGRfPQpsAh4j/NQlpkOjmgkO88
 cXHWKp3Lh8fN2Ddue8LwslyRzQ4kTJYoWNCVykfxryiB1Olb0RFFd0uBGFObCiTY7xhA
 RGBQqSrTpCbpoOYxpAJyjawk2Fl/FOapzErYQV0BKnpqLWsbdLPiI9axKErJiRfwa1+8
 M0ReHUIwf9YlJGziFyQKqaEfLhPoN3YrxZOUWDCMsV38k80nAsLZPEA9S42xzGRvS8z+
 ghFuAo1Nfp0g0Je8CL3ugiiKonTFj6EhRtHkB+EWi01jrNf/lyt7REJDdJYSgxac6+jA
 L4VQ==
X-Forwarded-Encrypted: i=1;
 AL+hErH2M5omJz3hMzzn6Y0DjyDjXY3CnsQM3Bb5QpWZCyHbKl4QA4ApsuuXat3WbgZULPqxbqfxtw/r1cpLLy5J@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHbIPheSBf7QP2uWwuY7MnV0PS0a9OHqdzTpkJlaAWJ14woc3Fp
 PJS0KnOgxjiK61wEZH701EQsYoKlXRkryMpCB+gQ/5WHLinMjl4KkqOnOG3svPcSxx9v8x+csf9
 ODZc5doPYZyH0UsxRkmSD2Nd7z/5azK06E/bMwvXF0dIUg8BpicWoVI99rwPHHStmzvRjDj4CxY
 WTELakYw==
X-Gm-Gg: AZFdTZeqk0ywUFrcgmmg0KT2Cfw4aIhfHNCSBAay1KCpyHGsL9B+Wl8N6yj0oSbiFMS
 JV28Qsh+JfiJgZALe9fnehO1sXex8yp4sl4pHe/EauFdtNOgD9ANOwqwDA8o0Dq5QuYYYGtnTvU
 gRfNPscnOLXzT+yihGYflXjdyncquXQ6vnkYnZIK93cSg0wCv4fXJjBaN5NxOnfKSR9LrfZbgKS
 WqEA5W5n8JR2qz9jDyUCwfClE/B/fG2OeEA07BRcelzY7R5dqQ/71K1ps8NhvYcpwc/slWl6ZT/
 5XDIVICRwyn5MkDr45fheym37OIgGcS0Z7yOU8B4Tzh89/PDkx3vj4iDb+7H2BBDXSnWHVan6Ot
 BErnSvkL54c28bhJvJpm+vf4R3HFgV4neTaslxc7S3jrvTo+ZJB070Iyt5CIJwgklhFU1Hjp+s5
 lRxuUx5C04tlETh0TWsogDimXFipWfgcrQzQiwfIFSIjcQN5Mls2id+hW8z9Ad5nwyKUWBYNrMQ
 PXbSJmxU2l7d1kpbGPF9a1lkCb07YSccWpL62uBWrL8D2jRoV0FCwGUILook9VCwg7LthWliBWD
 YLlPRrkmHALzz6+922DckT4YPuf07n0PDpK8J1x6ZCAr15Wasg30QZUZFQOilwpS3vTRTw54Oam
 fBXhgZJj1N27C0bQoO9neJ38qBSNijgxKafNSlsKAlwmZNsGvq7hZR1Vk72dTeYq4Vd/qmrN55y
 FFyAD5GLs/IM9p08A/WD0cKMeIAQAwAZNRT5vWrg==
X-Received: by 2002:a05:600c:4f48:b0:4bb:fb24:c500 with SMTP id
 5b1f17b1804b1-4bd92d2a392mr338405e9.20.1797358325467; 
 Tue, 15 Dec 2026 10:12:05 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfcaf37sm70203145e9.11.2026.12.15.10.12.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 10:12:05 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 15 Dec 2026 18:12:04 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Id6cb6e0d365b3985f6142159b8ebf9bdaafdd408
X-Gerrit-Change-Number: 2429
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2429?usp=email>
X-Gerrit-Commit: 71ca0201f86b649ae9339202da3af568c86b3950
X-Gerrit-Comment-Date: Tue, 15 Dec 2026 18:12:04 +0000
In-Reply-To: <gerrit.1797264174000.Id6cb6e0d365b3985f6142159b8ebf9bdaafdd408@gerrit.openvpn.net>
References: <gerrit.1797264174000.Id6cb6e0d365b3985f6142159b8ebf9bdaafdd408@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MjY0MTc0MDAwLklkNmNiNmUwZDM2NWIzOTg1ZjYxNDIxNTliOGViZjliZGFhZmRkNDA4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <df93503142469337ffb3149af1412d7000a6cbff-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdX0W-000000002D2-1Nx9
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: cmake: Document
 that minimum version is at least 3.20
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
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============3685308842934302225=="
X-Spam-Status: No, score=-4.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3685308842934302225==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="fYkbEoEo3WU="; charset=UTF-8

--fYkbEoEo3WU=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

R=
=C4=83zvan Cojocaru has posted comments on this change by Frank Lichtenheld=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2429?usp=3Demail )

Change=
 subject: cmake: Document that minimum version is at least 3=2E20
=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Rev=
iew-1

(2 comments)

File CMakeLists=2Etxt:

https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2429/comment/69af9e19_145ffddf?usp=3Demail :
PS1, Line 19: inc=
lude(CheckLinkerFlag OPTIONAL)
`OPTIONAL` can now go=2E


https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2429/comment/71bf4044_766d9fcc?usp=3Demail :
PS1,=
 Line 723:     endif()
We can now just use `check_linker_flag(=2E=2E=2E)` d=
irectly=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2429?usp=3Demail
To unsubscribe, or for help writing mail filters, visit h=
ttps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: com=
ment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Id6cb6=
e0d365b3985f6142159b8ebf9bdaafdd408
Gerrit-Change-Number: 2429
Gerrit-Patch=
Set: 1
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Rev=
iewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zv=
an Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel=
@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rf=
c2549=2Eorg>
Gerrit-Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>
=
Gerrit-Comment-Date: Tue, 15 Dec 2026 18:12:04 +0000
Gerrit-HasComments: Ye=
s
Gerrit-Has-Labels: Yes

--fYkbEoEo3WU=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>R=C4=83zva=
n Cojocaru has posted comments on this change by Frank Lichtenheld=2E</p><p=
>Patch set 1:<span style=3D"border-radius: 3px; display: inline-block; marg=
in: 0 2px; padding: 4px;background-color: #ffd4d4;">Code-Review -1</span></=
p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2429?usp=3Demail=
">View Change</a></p><p>2 comments:</p><ul style=3D"list-style: none; paddi=
ng: 0;"><li style=3D"margin: 0; padding: 0;"><p>File CMakeLists=2Etxt:</p><=
ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding:=
 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2429/comment/69af9e19_145ffddf?usp=3Demail">Patch=
 Set #1, Line 19:</a> <code style=3D"font-family:monospace,monospace">inclu=
de(CheckLinkerFlag OPTIONAL)</code></p><p class=3D"blocks" style=3D"white-s=
pace: pre-wrap; word-wrap: break-word;">`OPTIONAL` can now go=2E</p></li><l=
i style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;=
"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2429/comment/71bf40=
44_766d9fcc?usp=3Demail">Patch Set #1, Line 723:</a> <code style=3D"font-fa=
mily:monospace,monospace">    endif()</code></p><p class=3D"blocks" style=
=3D"white-space: pre-wrap; word-wrap: break-word;">We can now just use `che=
ck_linker_flag(=2E=2E=2E)` directly=2E</p></li></ul></li></ul><p>To view, v=
isit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2429?usp=3Demail=
">change 2429</a>=2E To unsubscribe, or for help writing mail filters, visi=
t <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings<=
/a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div=
 itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction">=
<link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
429?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></=
div>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div =
style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"displa=
y:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-C=
hange-Id: Id6cb6e0d365b3985f6142159b8ebf9bdaafdd408 </div>
<div style=3D"di=
splay:none"> Gerrit-Change-Number: 2429 </div>
<div style=3D"display:none">=
 Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank=
 Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </di=
v>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;r=
azvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: ope=
nvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Frank Lich=
tenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none">=
 Gerrit-Comment-Date: Tue, 15 Dec 2026 18:12:04 +0000 </div>
<div style=3D"=
display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> =
Gerrit-Has-Labels: Yes </div>

</body></html>
--fYkbEoEo3WU=--


--===============3685308842934302225==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3685308842934302225==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3685308842934302225==--

