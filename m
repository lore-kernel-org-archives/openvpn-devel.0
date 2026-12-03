Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EBC7606A322
	for <openvpn-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:46:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=cfvcyMLQ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=lHGYHqF4;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=lGWJ8TOZ;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Ny9/TUh1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3B95u/NhJzxQznXVusHhOCkZL6nU3eM9O16ozSu7qoA=; b=cfvcyMLQyJJ8vg+GzLRR/avfrX
	TnGITasOJN/VSw5CAjDceZpZLzwbFK63o/zQfGUeBWV7VKxUbg6GXvfT0DI1/fxjvYgk9+gtqNTsq
	DIqv2cG+sXH8w3e9/j01oS0pkSDgl4gqKWwcWch7O9WJLV1RJ1Xv4T5XE/LiSdDARqXI=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZ5GQ-000000007wr-1TEu;
	Thu, 03 Dec 2026 11:46:14 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZ5GO-000000007wl-1gX6
 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 11:46:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=6b3vkRR2iUxmWCRcIhKdO9MXTx4LBpc5RREQRXu466c=; b=lHGYHqF4m7VbMDyw1n8qKa3cTi
 5wsKZhBImujqr1vSEHLlJOrZiGlRpFa4pCEfMObihspuyksT/TOrBfM+4dxJE6Nad6IoiV8km1eZm
 ltvKbcXewiE6UNBvA6wSxtSTjtfjV+YyRh9JA7RN7LSimvAkOKXTtoLG39DRc5ddKsRU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=6b3vkRR2iUxmWCRcIhKdO9MXTx4LBpc5RREQRXu466c=; b=lGWJ8TOZSXsPmtUwT/McD+LstB
 mLkVbGeqVJgasx37vhoOFlRYz+VRXJwBmFQT8rZr0EVSaMPyrN8B+JUvbsKNzPK3UUks8bJs5Ekfl
 iiFRrbhxqe4PcTBQ//eBNryf7njULJ+ICrRQ9O9xvbW5wUyfU8Z8PUp25VmqWt0pb9LU=;
Received: from mail-wr1-f52.google.com ([209.85.221.52])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZ5GL-000000008SE-3L8N for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 11:46:12 +0000
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-4a9be758734so9118894f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 03:46:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796298363; x=1796903163; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=6b3vkRR2iUxmWCRcIhKdO9MXTx4LBpc5RREQRXu466c=;
 b=Ny9/TUh1wHUySWlO81qlmDujqy+uPl1Tm1ay/OFX6NDvGBIoOfavapCpq32EGynPSY
 4KXCJ5EE2s+xN6K/yLjZWwccniQbS33DYqDDq/HZK8oLGg2NHLSJ9AReobSLLSLGPhGc
 4fngj3QZOpegGgKZzVXjmb+uhh1HBCCm6IYoPymdysNu/JFwJPsvhI7KLG6J/+edEgc/
 kGnpQpSA0SR9QxbYwkgTSeaXk/Ur4B7uQqK0+8KBw7FcCn66JQamXi+JUGix3iHQjgWT
 jkFGOrVxWehhrGzKOZA1zrdIP1ScC/S4lqsfYKkjZAyij6T3WblH2jliRHkrj7T5xUin
 hriw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796298363; x=1796903163;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=6b3vkRR2iUxmWCRcIhKdO9MXTx4LBpc5RREQRXu466c=;
 b=OTU5JH8WMO8OGG8SHCQhDXvDCr6lFCiPTY462j1fF77EuKqQefaNpvETiqIKxvmklW
 wu/YBgESkiRvfr+9wvCZT6nvdLfSnZmiKcApfvgwm99G9fCN9OZ5/MEcbTjbLiDg/yUN
 ZqrvicVHlQzXGePPujmoEj7fRWMBjYPFnUq0N+a1XI9/YHd18yX8sZlwCxARfiu3hib8
 7IA5BhUUwWqIRyUqilEnGMjYRgjRCTSjKYqZYIqXaGXa3179uqESz984q3gxgB+p5Igk
 vgZcyAYHQh2PRmnsmUG0qsPyprq0GInlghc3x4bn56RL+DoJJhYPdU0NFDVi17ldlaZr
 SyaQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEuMOQyvzSkSXL2oYmoxM5/TdNg4vy1LjIoqlWKLBeSatmhImTz5kSchPziC8yn/naZvKxicZt/kntl93Ab@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+abIhmqIV/dVgpAnHc8C6LznwhnwnUOS7dPqRSYi4joLt3h3yK
 taWFQzc+HocTpagLqHPeHvsBEGO6nLMmu/ADFZoHQIoHXi/rfx2F6fxZZv6aUVR3PW4zJAibWbq
 4uG2M/sMex+GD2geKEXOAyTsFHITXtXZGOPdwBCVqEgZ484USjtHuGmZ84EBn2fsTKBc6erAVee
 LQPZdVFg==
X-Gm-Gg: AZFdTZe44V4G+1XsjiZ/QgfvrZw1dWvsQpAzltJtZ9MCthXZZhS0wwUUis7HXdzUG99
 YHS+v0kSFUV+Zh3s8rux0mz2l3/fwkEVvbkeRVijdlcCKJjHYxwHblw0hsGm2lcdINLKou26V29
 QOEWPTmUnab9ef9tVivqdMv3VQu+SrCJTQca+WAgq2FrQ+IlE3HgLc32V9hvtXnTZahb0vhzHQS
 HucToMPD6BYGoJQv8zAvbQ+Nk/rqg4E18xftb6tgakZRckI64xek2advey49tx6NF4LtCGGa0gZ
 opQJYYz/LDjUXubFXauuRG2GumdrizRLuVxLIHLw3O3HCAJw3HEPAc1isj7rOdQKg/5Dg9L6nwT
 BBZTaRx2VJ1MwZRogR4/swzXwwxwlWKu8kAsJkJtm7fHgpyL/c0DxRUNNvv0F2EneIOXGxHXw20
 hRtOgf08DP7g+Hhxr0bTUn+DNH19SUdiHj4WEsymYNx2zKOo4mST8NrwrAgWdCSRDd1+nO2GTCF
 wXaC6luKBf5uyyNyd8xlUmq5TPXJvJMW4XR/EZ45VTEQrrm0C7LcTIt7x7vwUCRPMxnmgvKEHkY
 DNZ9INhGQSF63uH+vdi45ynpohxNZiLQ/LGFsFeD7ofXVv5Q0H5gbEpqsTtlyjE+JtuQwi6q7vE
 ZtgMolSDEP7R6K32s4ltu4OPObT7zC1J0YEaSfB8MQVBRsrj5gpNil6zt00jYljturDx/p/ejrZ
 lPi/FNiwE1NG1muw==
X-Received: by 2002:a05:6000:4203:b0:4a7:557:f96 with SMTP id
 ffacd0b85a97d-4b10dc5e3ccmr69836484f8f.21.1796298363047; 
 Thu, 03 Dec 2026 03:46:03 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6ae2dd55sm81082549f8f.30.2026.12.03.03.46.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:46:02 -0800 (PST)
X-Google-Original-From: "Aravind O R (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 3 Dec 2026 11:46:01 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2
X-Gerrit-Change-Number: 2213
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2213?usp=email>
X-Gerrit-Commit: 9cbbf819dcc352e59843110c3bb0ceae5378245d
X-Gerrit-Comment-Date: Thu, 3 Dec 2026 11:46:01 +0000
In-Reply-To: <gerrit.1794933726000.I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2@gerrit.openvpn.net>
References: <gerrit.1794933726000.I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0OTMzNzI2MDAwLkk4ZmUyY2JlYWRkZTNiYWQyMTg1YzRjZWU4MjRlZDJmZTMwN2UyOWUyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <697778701ae66a393b239b9c4649635f48468767-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xZ5GL-000000008SE-3L8N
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
From: "Aravind O R \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: aravindor@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Aravind O R \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1455857780744119328=="
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1455857780744119328==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="KK3lrAgaFAg="; charset=UTF-8

--KK3lrAgaFAg=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

A=
ravind O R has posted comments on this change by Aravind O R=2E ( https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail )

Change subject: confi=
gure: add compiler and linker hardening flags
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 3:

(2 comments)

Patchset:

=
PS3: 
> Please rebase on latest master=2E [=E2=80=A6]
Done in patch set 4=
=2E


File configure=2Eac:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213=
/comment/bf3e333a_2d8dfa8f?usp=3Demail :
PS3, Line 1300:     ac_c_werror_fl=
ag=3D"yes"
> Full config log on the mailing list: https://sourceforge=2E [=
=E2=80=A6]
Thanks for turning on config=2Elog=2E Patch set 4 adds -Werror t=
o these checks, as in ACL_CHECK_ADD_COMPILE_FLAGS=2E

One note on the log: =
it is from the patch set 2 build (the openvpn-builds mail is for refs/chang=
es/13/2213/2)=2E Since patch set 3 the test program for this flag has "#if =
!defined(__aarch64__)" / "#error", so -mbranch-protection=3Dstandard is not=
 tried at all on the amd64 worker, and -fcf-protection=3Dfull only on x86=
=2E Going by your log, -Werror would now also keep it out there on its own=
=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213?u=
sp=3Demail
To unsubscribe, or for help writing mail filters, visit https://=
gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Ge=
rrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I8fe2cbeadde3=
bad2185c4cee824ed2fe307e29e2
Gerrit-Change-Number: 2213
Gerrit-PatchSet: 3
=
Gerrit-Owner: Aravind O R <aravindor@gmail=2Ecom>
Gerrit-Reviewer: Arne Sch=
wabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank=
@lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourcef=
orge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Ger=
rit-Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Comment-D=
ate: Thu, 03 Dec 2026 11:46:01 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Lab=
els: No
Comment-In-Reply-To: Frank Lichtenheld <frank@lichtenheld=2Ecom>

--KK3lrAgaFAg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>Aravind O =
R has posted comments on this change by Aravind O R=2E</p><p><a href=3D"htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail">View Change</a></=
p><p>2 comments:</p><ul style=3D"list-style: none; padding: 0;"><li style=
=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; =
padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"marg=
in-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213=
?tab=3Dcomments&amp;usp=3Demail">Patch Set #3:</a> </p><p><blockquote style=
=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">Please r=
ebase on latest master=2E [=E2=80=A6]</blockquote></p><p class=3D"blocks" s=
tyle=3D"white-space: pre-wrap; word-wrap: break-word;">Done in patch set 4=
=2E</p></li></ul></li><li style=3D"margin: 0; padding: 0;"><p>File configur=
e=2Eac:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin:=
 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213/comment/bf3e333a_2d8dfa8f?usp=3D=
email">Patch Set #3, Line 1300:</a> <code style=3D"font-family:monospace,mo=
nospace">    ac_c_werror_flag=3D&quot;yes&quot;</code></p><p><blockquote st=
yle=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">Full =
config log on the mailing list: https://sourceforge=2E [=E2=80=A6]</blockqu=
ote></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: brea=
k-word;">Thanks for turning on config=2Elog=2E Patch set 4 adds -Werror to =
these checks, as in ACL_CHECK_ADD_COMPILE_FLAGS=2E</p><p class=3D"blocks" s=
tyle=3D"white-space: pre-wrap; word-wrap: break-word;">One note on the log:=
 it is from the patch set 2 build (the openvpn-builds mail is for refs/chan=
ges/13/2213/2)=2E Since patch set 3 the test program for this flag has &quo=
t;#if !defined(__aarch64__)&quot; / &quot;#error&quot;, so -mbranch-protect=
ion=3Dstandard is not tried at all on the amd64 worker, and -fcf-protection=
=3Dfull only on x86=2E Going by your log, -Werror would now also keep it ou=
t there on its own=2E</p></li></ul></li></ul><p>To view, visit <a href=3D"h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail">change 2213</a>=
=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div it=
emscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itempr=
op=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D=
"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail"/=
><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=
=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"display=
:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-=
Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I8fe2c=
beadde3bad2185c4cee824ed2fe307e29e2 </div>
<div style=3D"display:none"> Ger=
rit-Change-Number: 2213 </div>
<div style=3D"display:none"> Gerrit-PatchSet=
: 3 </div>
<div style=3D"display:none"> Gerrit-Owner: Aravind O R &lt;aravi=
ndor@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: A=
rne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display=
:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; =
</div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-de=
vel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerri=
t-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-Attention: Frank Lichtenheld &lt;frank@lichten=
held=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Thu=
, 03 Dec 2026 11:46:01 +0000 </div>
<div style=3D"display:none"> Gerrit-Has=
Comments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: No </d=
iv>
<div style=3D"display:none"> Comment-In-Reply-To: Frank Lichtenheld &lt=
;frank@lichtenheld=2Ecom&gt; </div>

</body></html>
--KK3lrAgaFAg=--


--===============1455857780744119328==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1455857780744119328==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1455857780744119328==--

