Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 695F6606A31A
	for <openvpn-devel@archiver.kernel.org>; Fri, 25 Dec 2026 14:05:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=CPqJwwgY;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=k5n/jWms;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=lD+ZI50A;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=fOSHDPtc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Xl5/NepP7yruad8nqT9ouM9L8FUVduBEFuat9+QM7LE=; b=CPqJwwgYyYKgQIprImeMFhRWZV
	wCRuvBXRUmczrHGzc3pgF4dt9kThlApPSfUkRwPkR7A42VpmNftlPkxV8AGk84ngGYw/fIXTA++yf
	fuX0osQKWV4S1ajKtB3OJUJTno+XAI7wDpHYgWo1lDdV2TUJuSKzmroJ6Y7gjIG2HSqs=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xh5vJ-000000003hw-2DFh;
	Fri, 25 Dec 2026 14:05:33 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xh5vI-000000003hq-2BCv
 for openvpn-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 14:05:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=fPdeVYwXraq53RmhcVwpuRw05g9yWSd2lyK2FC6ZmtE=; b=k5n/jWms/Fs4O+KLBJ9O8oCa9k
 ITzibWNX2oPXbqbciM/bMaLdlcA3F4a/VGe7zpPdyBjOI6tsUwtbArUHBJfBq0Uep5VHCiy/L6GlE
 4okx287k/4d2pRoPxxmMQtdBHIH72hs0gpL1/f8fmx2TDfsQvRjyTigwhjCiQ665GxtM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=fPdeVYwXraq53RmhcVwpuRw05g9yWSd2lyK2FC6ZmtE=; b=lD+ZI50AQq/0R0KQRv/PhFqcNL
 BKnklmmW3Xkzh90NN8aA7xmxz7uIV3hGWCC6SgIIF8/JJBLivhneiQFbGz1bGSXVz6QGWqybVLVpM
 6jm3ktabFfyzUgjPY3qyTJCf0xBhyoLEPzGBFGmlGLjsP9E8iLTcFR09LpGH5IpgvrsE=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xh5vH-000000006bh-3T8U for openvpn-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 14:05:32 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bd8c5f3c53so25352435e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 25 Dec 2026 06:05:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798207525; x=1798812325; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=fPdeVYwXraq53RmhcVwpuRw05g9yWSd2lyK2FC6ZmtE=;
 b=fOSHDPtc02Fl4yeNfZtWnWJr8cz0edaMgn99ogDVfSUfT4cFXFkdLvCrCEquD9l2VC
 8X82W/MxW0TGWf6VFmlxv9BEM9LK5ZUxJv6wI3cFYXGVKddXVKMDSDrz3RsoeIpzIBQk
 7CJku4eRI5KKaa4sprqcCMeoVobgJrrEs/3U+GI/Kcr6PWs+ntaJINXFiq06t41CSt7g
 VL1S7paOa+kM7KyOUjJNXuiRMgi1jcEelP7AU0biiIX7GiBx9of8EsxE9ZPHVO/nwubO
 +ALZtiX9V+VI5dv27BvJgLB0JNvNrrNh4F34vf/QAJh8HT9pW1LFb1eL3+F7NhPa6jC7
 3/+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798207525; x=1798812325;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=fPdeVYwXraq53RmhcVwpuRw05g9yWSd2lyK2FC6ZmtE=;
 b=RGUXx1XiQaRyx3d5XRgE2354ph+YaAK7zzcdnrOvGboThbTfK0xkrFtUStWLBYw3Ow
 dcMLl8lB8zPY/RjSHAPMrhwafr0KhjJUD11ncA7WPZB+aGb4MG+PMkYmNdgOiHaT5wd/
 MDsvgGJxPTyVrZ6jNc1a+30EcX/ePdA78vb7FJb3EXMpBvkrikDqHeLCQOxnIMjTIKNL
 uu5RRYfQqFN1DvKsIEmgA/wGYS5T43zYF8cHnRuxZHSRPPAwNMFWe8Pwqw2GNxovBJMn
 tnm9K9uYe3Cae0/LpUGXoqUbl+q0tj9UbPVvbPtOIGE7wPIBT9TfbEd4IyMEzWr88wrp
 R+QQ==
X-Gm-Message-State: AB4q+uFmrEqQx8z+/Xh3OIxR/G1G1gt5d+bKV2OVq0+6Bkxt2oZQXcMV
 Yx6qrzKUGbDf4ibkIVZBSBEQjn0DmRvZU9G0psMSaU51JSkB47kSG5smQuhFhIoNnhjBZRBEdGy
 wMFVH5gSUaIXzgDRz2QELRw7QJicXI6J1jNTi+9togzBkNabfpmyVN/UVXF9qd3WR69txTPQrg/
 MZSIVRBQ==
X-Gm-Gg: AZFdTZfeBz3ycRZl4nmclfVuOOyxS3Svq1uLf4r/Nhx2Gat+fzw7BRvrSCzXECKAK/A
 SCVw39RetqXNz+2oCSwkHM2y5Jx4Ov77hRgKL76OShfe9Ohw1V/8QrwSmPfQtXkWnDHpWE9m2qB
 p+ETfq3q5HtmJa2YPCJuL1AYZvqwpDAvZ1KyA1NwqrmHI3ccTXc54PYRHgKs/l5tFVwwjP8g3/8
 sgwKthbEmN25bkU0pn8ao2dDJVytcjZI9BRvFbfPCcfPCbb5gccbaYhDQ6DG1Jt0mgXjPDTgJyj
 BJr/f7KEq4e3QtQ4wNRkNWVNwX+irqyw47XOMnZonTtJM9nbAkK4niMP2EXOuZTldoAfJsJHtA4
 Ykafd52xKJW2tNOkhHqKVPq3dHKqxQDuuUZpv5qVEzOhKoJgvFIwtajfmP/+VfNJhTI5kjT6AeF
 QZ4jJaFkfODG8WmoqcaTnk1WtYR7V7x2MFwHHYW7hwcBUZMjkEcpLUaF02AqZT0ShhT/9612nRj
 mOTUfAZkZta59LeT99iKtTFpekQSJoqspPT7u/m8VsesyDZ2gRnvyJCvnIQqthGdjtES663/uzX
 BRgMbB9DubWb8iVAAyThsef7CtLxAyjRSckakWlQYd+z1VtE3K7iwLnW/NQ5F/kRUYLSOIQKSdF
 JiHAJvadE2/nULDQ0Hczx8pgGgLwx8upZ1n2fjwnFZxk5yxXkzi5lLx1DglENaGjF71KE/W3ayJ
 DtJ9oE90HwrbQEJSKpvWd4anb9PZ4KuhIRXHtBeA==
X-Received: by 2002:a05:600c:3e85:b0:4bd:86e1:712c with SMTP id
 5b1f17b1804b1-4bdcf8dc30bmr197371095e9.27.1798207525134; 
 Fri, 25 Dec 2026 06:05:25 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2f8c51sm509539945e9.6.2026.12.25.06.05.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 06:05:24 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 25 Dec 2026 14:05:24 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I13a916207869a84b609909497eb7090517824226
X-Gerrit-Change-Number: 2478
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2478?usp=email>
X-Gerrit-Commit: 85ac1f01b74003cae1ab8b0505cff93329abef1e
X-Gerrit-Comment-Date: Fri, 25 Dec 2026 14:05:24 +0000
In-Reply-To: <gerrit.1798206914000.I13a916207869a84b609909497eb7090517824226@gerrit.openvpn.net>
References: <gerrit.1798206914000.I13a916207869a84b609909497eb7090517824226@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MjA2OTE0MDAwLkkxM2E5MTYyMDc4NjlhODRiNjA5OTA5NDk3ZWI3MDkwNTE3ODI0MjI2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <0243a15df883060ab43bb025c076e4c84fb3a3d2-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xh5vH-000000006bh-3T8U
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: Do not allow
 compress migrate to be pushed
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
 openvpn-devel@lists.sourceforge.net
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============2624510856841761872=="
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2624510856841761872==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="K7re3YDam4w="; charset=UTF-8

--K7re3YDam4w=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

R=C4=83zvan Cojocaru=
 has posted comments on this change by Arne Schwabe=2E ( https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2478?usp=3Demail )

Change subject: Do not allow c=
ompress migrate to be pushed
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E


Patch Set 1:

(2 comments)

Commit Message:

https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2478/comment/bc5f31f0_eaecb9a9?usp=3Demail :=

PS1, Line 10: can force a client into decompressing compressed packet  whe=
n it should
Typo: should say "packets" (plural) here=2E


File src/openvpn/=
options=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2478/comment/7350e=
e15_bdb9b16c?usp=3Demail :
PS1, Line 6776:             VERIFY_PERMISSION(OP=
T_P_GENERAL);
This also breaks ccd (which may be fine?)=2E If it's not inte=
nded, we may want `OPT_P_GENERAL | OPT_P_INSTANCE` here instead=2E



-- 
T=
o view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2478?usp=3Demail
T=
o unsubscribe, or for help writing mail filters, visit https://gerrit=2Eope=
nvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project=
: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I13a916207869a84b60990949=
7eb7090517824226
Gerrit-Change-Number: 2478
Gerrit-PatchSet: 1
Gerrit-Owner=
: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: R=C4=83zvan Cojocaru=
 <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Eso=
urceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg=
>
Gerrit-Comment-Date: Fri, 25 Dec 2026 14:05:24 +0000
Gerrit-HasComments: =
Yes
Gerrit-Has-Labels: No

--K7re3YDam4w=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>R=C4=83zvan Cojocaru has post=
ed comments on this change by Arne Schwabe=2E</p><p><a href=3D"https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2478?usp=3Demail">View Change</a></p><p>2 co=
mments:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin:=
 0; padding: 0;"><p>Commit Message:</p><ul style=3D"list-style: none; paddi=
ng: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bo=
ttom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2478/comm=
ent/bc5f31f0_eaecb9a9?usp=3Demail">Patch Set #1, Line 10:</a> <code style=
=3D"font-family:monospace,monospace">can force a client into decompressing =
compressed packet  when it should</code></p><p class=3D"blocks" style=3D"wh=
ite-space: pre-wrap; word-wrap: break-word;">Typo: should say &quot;packets=
&quot; (plural) here=2E</p></li></ul></li><li style=3D"margin: 0; padding: =
0;"><p>File src/openvpn/options=2Ec:</p><ul style=3D"list-style: none; padd=
ing: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-b=
ottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2478/com=
ment/7350ee15_bdb9b16c?usp=3Demail">Patch Set #1, Line 6776:</a> <code styl=
e=3D"font-family:monospace,monospace">            VERIFY_PERMISSION(OPT_P_G=
ENERAL);</code></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word=
-wrap: break-word;">This also breaks ccd (which may be fine?)=2E If it&#39;=
s not intended, we may want `OPT_P_GENERAL | OPT_P_INSTANCE` here instead=
=2E</p></li></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2478?usp=3Demail">change 2478</a>=2E To unsubscribe=
, or for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenv=
pn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=
=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" it=
emtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2478?usp=3Demail"/><meta itemprop=
=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:none=
"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"> Gerrit-P=
roject: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master <=
/div>
<div style=3D"display:none"> Gerrit-Change-Id: I13a916207869a84b60990=
9497eb7090517824226 </div>
<div style=3D"display:none"> Gerrit-Change-Numbe=
r: 2478 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div =
style=3D"display:none"> Gerrit-Owner: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: R=C4=83zvan Cojoc=
aru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerri=
t-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
=
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvp=
n@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date=
: Fri, 25 Dec 2026 14:05:24 +0000 </div>
<div style=3D"display:none"> Gerri=
t-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: N=
o </div>

</body></html>
--K7re3YDam4w=--


--===============2624510856841761872==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2624510856841761872==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2624510856841761872==--

