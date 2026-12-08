Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B60EF606A333
	for <openvpn-devel@archiver.kernel.org>; Tue,  8 Dec 2026 08:31:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Rx/9XdaS;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=gxfvkdz3;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=CdyN2H2s;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=BPTCT0b7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bCYOXcD/fTD7z4U+gp6w9w42ywWJxuj4U1HOsFPafqU=; b=Rx/9XdaSPW4rue95v+IYceVcBb
	66cwGm4JS9UDky9iTzom6P5eWFRlf+PTtpYcOGU+TVyw+spAE6m9N1BdlcNUP/E2lKwCpuizsmQTF
	GQUpTDFJ/qKVRNo9JQMCJVxbe20Y13X+qAkrSEIffmPNB0zyBJ1KxucQHa1efS9LNfds=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaqbp-000000001CI-1ngX;
	Tue, 08 Dec 2026 08:31:37 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xaqbn-000000001C2-1D6Z
 for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 08:31:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=DCt5z0n1829GThYGknoe5uPcD+KsnY05NYAfQPaMJlQ=; b=gxfvkdz3BYt+oVvBn5CKJdRwbH
 PaSFiB2JhI9AY11UkUUXmR+kTRDDV5ZRMLQ/cKdxjZpQaNVEX44j4JV24gm/o2/L5yFvUauD5FsZu
 YbXP5fypmCabepwC57K4Yoj8CzfAboV07ksYiFOA5YlpMvL0ahZntOdR28oR3QWQiUsc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=DCt5z0n1829GThYGknoe5uPcD+KsnY05NYAfQPaMJlQ=; b=CdyN2H2sMlyF6GrN16WPlejxU5
 48JPdcixwGNSqJNAzHdipbepygopFKVTuVcVHnundYuTM3nuPQVVO2eo59S3rvxK+dWNKDa3qBU24
 ZgmH8FZoznk/ALQ3vKvQB4TiV96a3CxmPA/HzfSnDYwAELlJpMnmJC6/YpRyxAdHAxpI=;
Received: from mail-wm1-f46.google.com ([209.85.128.46])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaqbl-000000003UA-0Szg for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 08:31:35 +0000
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4a9a8d6cea8so6814085e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 08 Dec 2026 00:31:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796718686; x=1797323486; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=DCt5z0n1829GThYGknoe5uPcD+KsnY05NYAfQPaMJlQ=;
 b=BPTCT0b7daUbWAwB3zq0xuAq5tVwti50YKGx+e7/tXX1uZg7qAIYL0ksI4+zu+tnpF
 z0Qk8Ui+bBEua+Jugp3ZgLMu8a1eiZ2U9LjuAeK90uIvysgJoSxOTa6xhBuArydeg4N4
 t+4nkaBF4BV0xpbm4rzuXQicza+g4X46CEeg17ht3D1iVvxbOShXaIbDFmwQRYuW8ezn
 k79NS4bjb7MppTAeAxYU28COwWWaLiaZoqCC1aqJmU/7PzwikvPA9eZh1hGrmDzimTuc
 bo65IJX8vKyBy+fEQF6Bw25MIaMlG12BJFvbscYZ7NeiQT3TzDcKPMYjYAt6uBigRD5z
 xXmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796718686; x=1797323486;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=DCt5z0n1829GThYGknoe5uPcD+KsnY05NYAfQPaMJlQ=;
 b=t1jyt/djiHgkor2hwGvg+srR1bOVaClZ1b3klYWW2/PRo9xZkjUrQX0/ftB/NpoeeF
 5j25cvF25LdxTy1wsMtDkFmFPrtnJBwSC2feE19QuHMlebvQEKq2MsCE9bxu8BYV8oyA
 6PLDB2GQsIaws7gEC9R8OKP8vg6cudBclLEvFdWmyIsfbWn8INLSVHziVMu3xnMI77C6
 wJoNHdxAiVsm5nYnTIQWhFwOUUFkuM4T6FRmRX971fD3FWWbYzlUWTOsCUwB0bwuxGUS
 dOP0jLGYTrM/sHSj+UbWjP3HoOwvmdAS3Bxy8nEEiSHTJoWqgLQvKOMPF4nCOu9ZYE2y
 Zpmw==
X-Forwarded-Encrypted: i=1;
 AL+hErG3qi6WmSo9DnaK2qDg8MJIDmkLaKrNfaK2Ml9oDdpfYRJp7nR9aeBetk7HQBv8+rwcPwcY10fD+8I7OQ7V@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8fZTJv0/QCZSLZt10zdYZcJLC9e0YMCnwMJJyiX1gfRddeiXuj
 uqzLSLMK0dRh9d/z5WaNqkn0O2L1kiGKSTFiIYjBCKTRF90QGxTlAiAY2aTKrVGhYJKstMJun/V
 Xha89JrWV12S51L7Qv5HfFHt/CGJ9lazj3ewAFL/q32MQZ8sa14yG5YFxgg+d+3ZP1arU
X-Gm-Gg: AZFdTZcCAeyduh0ID1l5CujEioOsc2Au80BL1UcxjX8hrCJkWdlCOevXdt5nKGIWCfg
 rn9ljoSGfiKPfV8xw13khsh8yWEjFfuqrSNDKmJglhKwUX4YbG2sMXdaWJ1jfrYyf8YSmINiroK
 sI7NK52NXBhOVvxc/O5mpP/oyIxhSgO8NxOKOspYdAKPXhscyZi/8ibvC6wS0x9VpAqc47KiLyB
 8hXnISEHo2H7lPJk7j5Pgfo/Xr1sxsRXUEkq31grgHRQ3F71EVll6L+KwDotJt83W931fq6f07W
 dJDKcWgZIuoI6c1i58pL1glPWDox1VNHF0WYE+fuaSV3uCCs8le5r+7rpz2ua063rZb2ODYlk1Y
 tf4XMIIxMk+27jlc3CxHYkXGdNOOQLnlFV3vI3qyxiUrJBfssr/GJv0VFOmBOY1uOkvsbmwX1CK
 OmVkMzzH8ZZixyZRAjhyBdcw3aSM3Q0QXtNbU0/E1Eby8c0j4pCSGdQ6kr6h6GJ1Vr9VPP+KrSD
 4/Yy5U5Z/M6m98lO3XCLZY6iRXhnWouMQ4/H01kvakE9yE6Jv5oMsy3XiBZd6n3PMw72BK8kYzx
 q+gakZyeLn41T9HJEJRrmfPpfZedLC37ZLNB6SVOuuVwc1tJEZ0B+t74wZUE0Co7mJFySEiwc+n
 U6ZDXDINGbLx8ZXh05dv527nPyBU1VvPe81veEFatqoM4/fdvO5aGstplOFOYSHUkhBX4qAHLtN
 UEc9QNZwRS6zzWOA==
X-Received: by 2002:a05:600c:8b56:b0:4bb:6a78:7c42 with SMTP id
 5b1f17b1804b1-4bc06ba0276mr41017905e9.1.1796718686337; 
 Tue, 08 Dec 2026 00:31:26 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc07bf5325sm35383065e9.1.2026.12.08.00.31.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 00:31:25 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 8 Dec 2026 08:31:23 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 5
X-Gerrit-Change-Id: I8f3545f703126dbe96f809e69ad351749b14b1e1
X-Gerrit-Change-Number: 1719
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1719?usp=email>
X-Gerrit-Commit: 05458f819cd4616f46e2d080d6017fcf19dfc501
X-Gerrit-Comment-Date: Tue, 8 Dec 2026 08:31:23 +0000
In-Reply-To: <gerrit.1782134588000.I8f3545f703126dbe96f809e69ad351749b14b1e1@gerrit.openvpn.net>
References: <gerrit.1782134588000.I8f3545f703126dbe96f809e69ad351749b14b1e1@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyMTM0NTg4MDAwLkk4ZjM1NDVmNzAzMTI2ZGJlOTZmODA5ZTY5YWQzNTE3NDliMTRiMWUxQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <d6b10e6ce55be1f31e90bbf94a8230c2881d2937-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xaqbl-000000003UA-0Szg
Subject: [Openvpn-devel] [M] Change in openvpn[master]: Support p2p NCP
 negotiation in p2mp mode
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
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com,
 lstipakov@gmail.com
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============9112359466115185771=="
X-Spam-Status: No, score=-2.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============9112359466115185771==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="HP+mQYFgyVY="; charset=UTF-8

--HP+mQYFgyVY=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld, Lev =
Stipakov=2E

R=C4=83zvan Cojocaru has posted comments on this change by Arn=
e Schwabe=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1719?usp=3Demail =
)

Change subject: Support p2p NCP negotiation in p2mp mode
=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 5: Code-Review-1
=

(5 comments)

File src/openvpn/multi=2Ec:

https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/1719/comment/44bfe786_a66dfa9e?usp=3Demail :
PS5, Line 1726: 
T=
wo blank lines here now=2E


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/171=
9/comment/892466ff_c7d8e036?usp=3Demail :
PS5, Line 1738:     msg(D_TLS_DEB=
UG_LOW, "Note: peer reports running in P2P mode "
The log level went from `=
M_WARN` to `D_TLS_DEBUG_LOW`, so an admin expecting this to be logged on th=
eir default setup log level might be surprised they no longer see it even w=
hen it applies=2E


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1719/comment=
/a0118c7e_9855bf41?usp=3Demail :
PS5, Line 1738:     msg(D_TLS_DEBUG_LOW, "=
Note: peer reports running in P2P mode "
The comment says the log message s=
hould be gated on `support asymmetric peer-id`, but it is not (it always ap=
pears)=2E


File src/openvpn/ssl=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/1719/comment/6331b2a8_364b9333?usp=3Demail :
PS5, Line 2359:        =
         /* If the peer is using NCP P2P we also enable p2p NCP allow
Typo:=
 "enable p2p NCP to allow"=2E


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
1719/comment/e10b02cd_71a673a5?usp=3Demail :
PS5, Line 2361:               =
  multi->session->opt->push_peer_info_detail =3D 1;
Here (and above) we sho=
uld probably just use `session->` instead of `multi->session`=2E The code i=
s correct, and it's the same pointer, but `multi->session` is what the rest=
 of the code uses, and it's less verbose=2E



-- 
To view, visit https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/1719?usp=3Demail
To unsubscribe, or for h=
elp writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch=
: master
Gerrit-Change-Id: I8f3545f703126dbe96f809e69ad351749b14b1e1
Gerrit=
-Change-Number: 1719
Gerrit-PatchSet: 5
Gerrit-Owner: Arne Schwabe <arne-op=
envpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=
=2Ecom>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerri=
t-CC: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-CC: openvpn-devel <openvp=
n-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Lev Stipakov <lstipako=
v@gmail=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
=
Gerrit-Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Commen=
t-Date: Tue, 08 Dec 2026 08:31:23 +0000
Gerrit-HasComments: Yes
Gerrit-Has-=
Labels: Yes

--HP+mQYFgyVY=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld, Lev Stipakov=2E </p>=

<p>R=C4=83zvan Cojocaru has posted comments on this change by Arne Schwabe=
=2E</p><p>Patch set 5:<span style=3D"border-radius: 3px; display: inline-bl=
ock; margin: 0 2px; padding: 4px;background-color: #ffd4d4;">Code-Review -1=
</span></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1719?us=
p=3Demail">View Change</a></p><p>5 comments:</p><ul style=3D"list-style: no=
ne; padding: 0;"><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/m=
ulti=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margi=
n: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1719/comment/44bfe786_a66dfa9e?usp=
=3Demail">Patch Set #5, Line 1726:</a> <code style=3D"font-family:monospace=
,monospace"></code></p><p class=3D"blocks" style=3D"white-space: pre-wrap; =
word-wrap: break-word;">Two blank lines here now=2E</p></li><li style=3D"ma=
rgin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"=
https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1719/comment/892466ff_c7d8e036?u=
sp=3Demail">Patch Set #5, Line 1738:</a> <code style=3D"font-family:monospa=
ce,monospace">    msg(D_TLS_DEBUG_LOW, &quot;Note: peer reports running in =
P2P mode &quot;</code></p><p class=3D"blocks" style=3D"white-space: pre-wra=
p; word-wrap: break-word;">The log level went from `M_WARN` to `D_TLS_DEBUG=
_LOW`, so an admin expecting this to be logged on their default setup log l=
evel might be surprised they no longer see it even when it applies=2E</p></=
li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom:=
 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1719/comment/a=
0118c7e_9855bf41?usp=3Demail">Patch Set #5, Line 1738:</a> <code style=3D"f=
ont-family:monospace,monospace">    msg(D_TLS_DEBUG_LOW, &quot;Note: peer r=
eports running in P2P mode &quot;</code></p><p class=3D"blocks" style=3D"wh=
ite-space: pre-wrap; word-wrap: break-word;">The comment says the log messa=
ge should be gated on `support asymmetric peer-id`, but it is not (it alway=
s appears)=2E</p></li></ul></li><li style=3D"margin: 0; padding: 0;"><p>Fil=
e src/openvpn/ssl=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><li s=
tyle=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><=
a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1719/comment/6331b2a8_=
364b9333?usp=3Demail">Patch Set #5, Line 2359:</a> <code style=3D"font-fami=
ly:monospace,monospace">                /* If the peer is using NCP P2P we =
also enable p2p NCP allow</code></p><p class=3D"blocks" style=3D"white-spac=
e: pre-wrap; word-wrap: break-word;">Typo: &quot;enable p2p NCP to allow&qu=
ot;=2E</p></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"ma=
rgin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/17=
19/comment/e10b02cd_71a673a5?usp=3Demail">Patch Set #5, Line 2361:</a> <cod=
e style=3D"font-family:monospace,monospace">                multi-&gt;sessi=
on-&gt;opt-&gt;push_peer_info_detail =3D 1;</code></p><p class=3D"blocks" s=
tyle=3D"white-space: pre-wrap; word-wrap: break-word;">Here (and above) we =
should probably just use `session-&gt;` instead of `multi-&gt;session`=2E T=
he code is correct, and it&#39;s the same pointer, but `multi-&gt;session` =
is what the rest of the code uses, and it&#39;s less verbose=2E</p></li></u=
l></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/1719?usp=3Demail">change 1719</a>=2E To unsubscribe, or for help w=
riting mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settin=
gs?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=
=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://=
schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/1719?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn <=
/div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: I8f3545f703126dbe96f809e69ad351749b14b=
1e1 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 1719 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 5 </div>
<div style=3D"display=
:none"> Gerrit-Owner: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div=
>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank=
@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer:=
 R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-CC: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<=
div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@list=
s=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attent=
ion: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; =
</div>
<div style=3D"display:none"> Gerrit-Attention: Frank Lichtenheld &lt=
;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Com=
ment-Date: Tue, 08 Dec 2026 08:31:23 +0000 </div>
<div style=3D"display:non=
e"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-=
Labels: Yes </div>

</body></html>
--HP+mQYFgyVY=--


--===============9112359466115185771==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============9112359466115185771==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============9112359466115185771==--

