Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22D50606A31C
	for <openvpn-devel@archiver.kernel.org>; Sun, 29 Nov 2026 04:16:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=RQWT+GsB;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=f9Qf6KM1;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=dAi1KrAY;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=eGy9K3qP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=B7/dGa/fQZ8j03YMOm/6gN0qOyTenqCzfQPVFOvJy9A=; b=RQWT+GsB/nDm15NAwnWR2PqFTz
	HVKk6+tmCDhM1GDhJsap8LgD/XOzmCLktVEf+KRQqYAOYnyVgLnHoyX/6YZthSvRXFeUWJdx7LV8N
	o17xC3I73m5LYu+2XKZHbuSpSuhm3iddBZf5otpfn1nH9PaiV3ox6s5uvtw5sL07eFSU=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXWLD-000000003hs-3UdU;
	Sun, 29 Nov 2026 04:16:43 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXWLC-000000003hl-2UyU
 for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 04:16:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=oebsjxVqqJ4Zmg0Qr8lkOEw7L40lCXsMO+8nZ3igR+Y=; b=f9Qf6KM1d7Cy/ispJs+ToRmLkQ
 KCtxSdyN+5BWQcPvguK9oJ9GM/Vc8OLWVQEeyE8I8zHTKrxdbfUX8kJ7mrf7Bn1raWy0QAyFuOB7a
 dGskHPCapO6MWGk/Y/Du4BdfOcYjk0mH4zLPxSPkd2hU/XgoVbTCVw+wxjxMiSuA7RuQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=oebsjxVqqJ4Zmg0Qr8lkOEw7L40lCXsMO+8nZ3igR+Y=; b=dAi1KrAYSG0S7MQxUP4tlXLOt4
 3r78aSIoStQ2InYH9AlCsjSwAy/BymYbgy4hUNKMIKnZM/QCZoIUguHupu31ZmNwLEWCGrD09u1pW
 WxmX2FmaYTdiuEk5CW7z8QgJgdO1Y9jrErHPbdJqSraCI3HHTrOyO1v+TA5PoML44kAQ=;
Received: from mail-wr1-f53.google.com ([209.85.221.53])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXWLB-000000002sN-3hc9 for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 04:16:42 +0000
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4a2f4ca0dcfso5321413f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 28 Nov 2026 20:16:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1795925795; x=1796530595; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=oebsjxVqqJ4Zmg0Qr8lkOEw7L40lCXsMO+8nZ3igR+Y=;
 b=eGy9K3qP1SN/Tds0mBDsXKW1czFy3aVFI5eMx5Y1FJD9/qTgJ1Hn2o2l4H37A7FODh
 4epJV2nOP7mtfUoQaBeojSa5GQjP/F/RSGeeYKYWo3Yrc8TcmQuzkrTDQBToL3883d4z
 5ijj8w1IIpuD5JLIXloDmceTRDigSbYA2N7VyDfRIckVQDzy2HtqG97ngWs38YscTIUq
 b20N577IgyzaSe3DRqJux6n2rjm6N74RHNUTO6ANq+VRApTvkzAcSSaZtInjOV3dSbO4
 SbRQveaX2k80c9zzBkTGSQ3Scu0M8dF+iHCBqW4J5gLEZ4LX4C/VVjZ+a8PNlQscUELE
 YMnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795925795; x=1796530595;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=oebsjxVqqJ4Zmg0Qr8lkOEw7L40lCXsMO+8nZ3igR+Y=;
 b=lflkadaq4tpqlxSzhc/2TnX83gn9Utrtvx2J+oklcSZPuUYYOfXFy5C3XV/hetLveH
 gMON0rg5nTEuTu4gNtBW2xIzdhQ0ShF0mnxPNeqk+B5OoDaJoqvwqTswQN6YDHqMYQjB
 ANVzylSfPkAxzV31ydP1wpQXROZOQmoEE7pZS4LzGOgh0BHXpsPMEtoFgyxB6KhVPlLb
 IA527XUo5dcg+DxoVLZJbCNQo1B2+ro1XZxdTh1ARrVflJHLTnFtE+7zg56JLUfDbvS+
 iNCZPCY4xBgTuF7/wR7//arqWClqtM6kVq1iy+Igz5pykfmmKKDHIUd7J17/kS0mfZhh
 wnLA==
X-Forwarded-Encrypted: i=1;
 AL+hErGMMYoBHDOZsrMpTPWSD38URtaW+oL32WSIN1RkO/ruaTQecywtgalzfbAcLw7n94RgLuUMhRCIUu9I3jBH@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+FZ/9zUXbN5mf80NgnjymAyLJkQytIgfUNG8++UqgG17Z0TtXx
 wg7GJL6iYiDGqpdptS35543xvDB2beMGuRWQhPFO3/w+DmZsxnWYQKr9ubQ03H8PDTJgSCvoUEt
 G4MoP4S+C7+HeGtH30u90QOrAACDwz4c7DIo4u2bvNOC92k6IoUhr576COtz1C5LDATAW
X-Gm-Gg: AZFdTZerYgIbKVCdzbGaKoWhxtymV9/eWLPw1vc4thgYx/K+lC+VemZRGvAImThI4Ag
 8WuCrmAM1W44FwAPpRfy5CqJkQyzLu2sdG/B5U1N/iWioXVirz5xxkS89LKtpZw86MrdjZqLVbd
 ujZP/BxYIKIT9UfbETYSaakOA/soE0oRIfFNz+Bi0qRcEObUED/Z7IfEHMd7PLdYEuROjbp00yy
 fTJRq0BqsKaTkFK7thTqYOLZ1gDUFcV58v1MF084vNR+DIQIjtXDAAhYqYV8SUFQt2aXgw6iZgy
 y/o/8V6sCAsGUCPHy2S968OHbULuRK5Fb5qj9btEnMzeK6SGkJqjnE2MtEpC9CUDFIv3THNIjkz
 pkC2vYvZAoUrfQXF+zvEgWdXMnN9ZjKOwVsw2wROp2MLbs3SspIZigT3Yfs8w6tY2d5fFV1iBu7
 ho1JYz2MIvkTpBLAVdW5Mj7OhT992ipsLg/C/tswZh6UZnDQPMoAjLCMyjAcdwJC5TzSqxqojFA
 0zhGgdymfVP2kMsFlFsHPKFsizfGW1Id+90nbhWWJ4V/pN4U5enXQcsfszWd+pp/CK/WOxqytOS
 y/JJB4DX+XxjJh2JpqkffnrNKCGE32YQl99iwLniXhEII5nO1u+JgjOENjNwZPZRvzVb2BS2+2t
 70Wh6/yQFIs8/bXBXkEtNU26vnp4mh++wjdfjbUWlnjq44A6e7y0RNRjAjnnhg6BoIQaXzeszI4
 fFA2iRuU9/O/sNNSU=
X-Received: by 2002:a05:600c:a05:b0:4bb:5e6b:49e with SMTP id
 5b1f17b1804b1-4bb88807c0fmr589409285e9.6.1795925795240; 
 Sat, 28 Nov 2026 20:16:35 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb8538b09bsm1478742415e9.4.2026.11.28.20.16.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 20:16:34 -0800 (PST)
X-Google-Original-From: "Aravind O R (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 29 Nov 2026 04:16:34 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2
X-Gerrit-Change-Number: 2213
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2213?usp=email>
X-Gerrit-Commit: 9cbbf819dcc352e59843110c3bb0ceae5378245d
X-Gerrit-Comment-Date: Sun, 29 Nov 2026 04:16:34 +0000
In-Reply-To: <gerrit.1794933726000.I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2@gerrit.openvpn.net>
References: <gerrit.1794933726000.I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0OTMzNzI2MDAwLkk4ZmUyY2JlYWRkZTNiYWQyMTg1YzRjZWU4MjRlZDJmZTMwN2UyOWUyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <892b84d09368d3266875d49994fbbac61aa0fba1-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xXWLB-000000002sN-3hc9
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
Content-Type: multipart/mixed; boundary="===============2892247907281987448=="
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2892247907281987448==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="gbsJhg1bou0="; charset=UTF-8

--gbsJhg1bou0=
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

Thanks for the log=2E In =
that run configure printed "checking whether to add -mbranch-protection=3Ds=
tandard=2E=2E=2E yes", so the test program built with the option, and make =
then failed on it=2E I could not work out why=2E The clang 19=2E1=2E7 drive=
r rejects the option for x86 both in a one-step build and with -c, and so d=
oes clang here (19=2E1=2E1 and 23, also with --target=3Dx86_64-unknown-free=
bsd15=2E1)=2E If the config=2Elog of that run is still around, the lines af=
ter "checking whether to add -mbranch-protection" would show what happened=
=2E

Patch set 3 does not depend on that any more: -fcf-protection=3Dfull i=
s only tried when the compiler targets x86, and -mbranch-protection=3Dstand=
ard only for arm64=2E This is checked with #error in the test program, so -=
m32 or --target in CC or CFLAGS count=2E On x86 Linux the probe results and=
 final flags are unchanged in all my configure cases, and clang -fsyntax-on=
ly for x86_64 and i386 FreeBSD, aarch64 FreeBSD and Linux, and arm64 macOS =
shows each target only accepting its own flag=2E


-- 
To view, visit https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail
To unsubscribe, or f=
or help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings=
?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Br=
anch: master
Gerrit-Change-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2
Ge=
rrit-Change-Number: 2213
Gerrit-PatchSet: 3
Gerrit-Owner: Aravind O R <arav=
indor@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eor=
g>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-CC: =
openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: A=
rne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Frank Lichtenhel=
d <frank@lichtenheld=2Ecom>
Gerrit-Comment-Date: Sun, 29 Nov 2026 04:16:34 =
+0000
Gerrit-HasComments: No
Gerrit-Has-Labels: No

--gbsJhg1bou0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>Aravind O =
R has posted comments on this change by Aravind O R=2E</p><p class=3D"block=
s" style=3D"white-space: pre-wrap; word-wrap: break-word;">Thanks for the l=
og=2E In that run configure printed &quot;checking whether to add -mbranch-=
protection=3Dstandard=2E=2E=2E yes&quot;, so the test program built with th=
e option, and make then failed on it=2E I could not work out why=2E The cla=
ng 19=2E1=2E7 driver rejects the option for x86 both in a one-step build an=
d with -c, and so does clang here (19=2E1=2E1 and 23, also with --target=3D=
x86_64-unknown-freebsd15=2E1)=2E If the config=2Elog of that run is still a=
round, the lines after &quot;checking whether to add -mbranch-protection&qu=
ot; would show what happened=2E</p><p class=3D"blocks" style=3D"white-space=
: pre-wrap; word-wrap: break-word;">Patch set 3 does not depend on that any=
 more: -fcf-protection=3Dfull is only tried when the compiler targets x86, =
and -mbranch-protection=3Dstandard only for arm64=2E This is checked with #=
error in the test program, so -m32 or --target in CC or CFLAGS count=2E On =
x86 Linux the probe results and final flags are unchanged in all my configu=
re cases, and clang -fsyntax-only for x86_64 and i386 FreeBSD, aarch64 Free=
BSD and Linux, and arm64 macOS shows each target only accepting its own fla=
g=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=
=3Demail">View Change</a></p><ul style=3D"list-style: none; padding: 0;"></=
ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2213?usp=3Demail">change 2213</a>=2E To unsubscribe, or for help writing ma=
il filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3D=
email">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/Em=
ailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2E=
org/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/2213?usp=3Demail"/><meta itemprop=3D"name" content=3D"View C=
hange"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: comm=
ent </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div=
 style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display=
:none"> Gerrit-Change-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2 </div>
=
<div style=3D"display:none"> Gerrit-Change-Number: 2213 </div>
<div style=
=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display:none"> G=
errit-Owner: Aravind O R &lt;aravindor@gmail=2Ecom&gt; </div>
<div style=3D=
"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eor=
g&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenhel=
d &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerri=
t-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
=
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvp=
n@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: F=
rank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-Comment-Date: Sun, 29 Nov 2026 04:16:34 +0000 </div>
<div =
style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"display=
:none"> Gerrit-Has-Labels: No </div>

</body></html>
--gbsJhg1bou0=--


--===============2892247907281987448==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2892247907281987448==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2892247907281987448==--

