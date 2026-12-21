Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F00D606A333
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 12:46:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=cJ8l/6LG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=KVmEL1Yv;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=FzaHc391;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=MqXcMgGR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/UFyZ4gAACUNnM41nwEZEevJPkxUvCHkzK2XN7mKhLM=; b=cJ8l/6LGVqxjC/Xunv7MWJ5Yns
	ItlyBbrMuzdm5elz8bg5u7HsZMyCiVVGWJ0+gikJ0v3L7BA+qttdZmM4plZbK7kuAUR437x0bR2WW
	zRDBr9wfxMDyTOKFKess+fGPZULFG46HKqRIT1BBvmvbjqpZHC7WpR76FpMkAFdB8uo0=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfcms-0000000071Z-3xWK;
	Mon, 21 Dec 2026 12:46:46 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfcmr-0000000071I-01bV
 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 12:46:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=eW6ijrHpZsD2kpZupEDs24MipkQzW7FCIJuc7rukcAw=; b=KVmEL1YvcRbektTdOCZfokkWmL
 SbHucLBFXxMBG+IB6tram/toFKhq+lWA9XBUKcE3EHtc0EEDCKqFU+sOuGRW6U4oNOt2/hXADR0ic
 uHan8DALCumdrvyv4ThcPlq39bn5HTIoxc/u2TdpA+14DO0ArmHOFULtOaXoM4ORP9GE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=eW6ijrHpZsD2kpZupEDs24MipkQzW7FCIJuc7rukcAw=; b=FzaHc391ejlXylcOQL+EN3BuWm
 /7MSnkgTJ130zVqwsucZljl7cpEylV/ulXdgbUJDDW8gj3rCYE7qU+3Q6cwXDmjAdk9bDhu6Nii62
 oVdldvm/S2UMGx4N+8X67pnAT1yvfaD71X3PtYEF0hUSmc0Tw1kJp0LTiIGqnrekyY+Y=;
Received: from mail-wr1-f43.google.com ([209.85.221.43])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfcmp-000000001ma-2Qd4 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 12:46:44 +0000
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4ec2f1f8ebcso2463498f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 04:46:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797857197; x=1798461997; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=eW6ijrHpZsD2kpZupEDs24MipkQzW7FCIJuc7rukcAw=;
 b=MqXcMgGRToQA1aMXch7kJxDo8ETGnOUA2lyk7zXG8H4KpgER55fhiO8M7lcM1aHCR5
 zxPjDBcSYUaSrRDGPWIBldCP5uYeTTYkSWuVnYFMtMNO92QU5S1z12PNpx9ppdwNjLzw
 wWhgrauxZyFnIhTvMKsrf+H9uR7oCmcm5ZT4Js8c6Cak/HyO8ZEJn/xjkgfrMX+L43hd
 dk0F5Wu4i/8pzqN1b3MDXAyyb2LLtpP05eZh9brK3FcEBbVB9tejFxb5US5YwPgEisqD
 nw+tGbTnOa0bqflkfLLVNz/kO25vrf76uN0y1QwHaqc/DKlNLJx8NtXulav/Q4ElhViK
 8Ieg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797857197; x=1798461997;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=eW6ijrHpZsD2kpZupEDs24MipkQzW7FCIJuc7rukcAw=;
 b=glld4DTvr1nLnOUwvRurOSQAlQm/1eW0rKIcPpbSCC9QaKEO51ogD855JmqUvJWbiZ
 qbuKxq1udbUQoH/kFPMA6OrsEtRozdwQwzyw33nx5LCnQzyNguL2r8T88VV6rAQNiAOw
 ci0wp2GEJkeOlQUHFKIy9t2tZhqvAgBxjRCr8oNSNj8d4VXrzgli8Gdflg9b4S7Em9d/
 1aH1xQQa0tojbrqxxqgqwBW7xEHY3MdUzYwM42k4SQ9umtwCx9+hiVWCLVSknMWkJoao
 8N9I0CKTsZT4BymcX6iZH7rOMPq1C8nxCdRDHHfj9Q9Vo9HO9CpICTTEhiHoBgXP1BYp
 LtzQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHPt3sWb/J0zaVQ2k+VUW1ROJBA48CtQJwvpFes81kU+xt/4Od8B6XM4F9ME7SwFEIGXt2Wfxh+x72Z+6tj@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHS+cUu6+JYpMShALjF96e1aEEkLp82z5Nx+5V6XcG95Rs8W98N
 hqZaFeZg/7PTVPUZEAb+HNfIAvgEYj8Alii7Ud9y4l9z7N0/C2pHAFyiuEoqwrrArLinDagtXKW
 Pn4icjTLKrvkYgi4NaHU5CxsVBg2dnbPgFkkgsqKjOzg1sJtDP7dxPVXdBUDWk3BTixnj
X-Gm-Gg: AZFdTZdEF5fszPtWN9STci7TXbAQdTaBugv1Qg9oTRvK1c+tqvluh5fNBCQLVfnCTwf
 W3ur5mQ1Zs0T5STlCKNurCOHAn34VRjSuHEcaIIMhL4o2yQr/5KZV5wv3da3EM4jz9i8CO2cfrM
 Su202f5rjLhSDPymXILUGHkVbXSoUuyoQBXodvoalxZ5agZ8XU79Jgd8+eM1ig1H/MNJ5XdgYGi
 JmvNQoTMoISui7Dr3ma+tJ472G2ePz7zxKMxrCBZx5wnQZQYEsuLDIgUy6tXMujjmzQVeRqsJV9
 23EA5NSfo1D1SUYX86/d+p0CHuJemVhXtlJlWqODIE7of3MmLvsJGqHEPBsz1QBZ2c8WKF0wcuG
 NPVWQh1yl1zHO7nyKYEnjgCcmipWO14EKeU5+51IvEl3I3BJrjXjFC7NnKNzy6G/161Zapc1V3G
 eKuOWovj2NUUrQu3GoCJWPD+M2oi9vvLHBDW6wh4EYrry20gG6HrF+aKDWpLnph/GkIXBwyaX10
 s/XR8vmffqDUZJUiNUtKxxqbj3hse9HPic94d+Nb1lEGI1iv2P67M64neSujGL5sqWeRpMnt+JT
 VGOQHM4wxCVBK+NokgDQavHuBvrivd5lxEIvOl22JU1AtipBR4MiEaHAZ0DqTUt+9LAmHeFmFSk
 rHQWa6UrOOeURYZa0HguNzRBnCs34gNph57dECe+lCg8YlE3EDJFFMzHnmR2RgePlqoQqmy7KK0
 GSQZMFb4S9Ptc8wx8w67CPG7fdfTGbzBQacOu1+Q==
X-Received: by 2002:a05:6000:41d9:b0:4ef:7564:2785 with SMTP id
 ffacd0b85a97d-4ef75642939mr9760224f8f.54.1797857196762; 
 Mon, 21 Dec 2026 04:46:36 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efd74898d5sm9030686f8f.25.2026.12.21.04.46.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 04:46:36 -0800 (PST)
X-Google-Original-From: "Hansaem Wi (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 21 Dec 2026 12:46:35 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ief6cb27f745adf127847bc1966732b702ba267e3
X-Gerrit-Change-Number: 2449
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2449?usp=email>
X-Gerrit-Commit: d9eb7165a775aa7ce7eeb8e3ee6e2d229ce82d75
X-Gerrit-Comment-Date: Mon, 21 Dec 2026 12:46:35 +0000
In-Reply-To: <gerrit.1797643613000.Ief6cb27f745adf127847bc1966732b702ba267e3@gerrit.openvpn.net>
References: <gerrit.1797643613000.Ief6cb27f745adf127847bc1966732b702ba267e3@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjQzNjEzMDAwLkllZjZjYjI3Zjc0NWFkZjEyNzg0N2JjMTk2NjczMmI3MDJiYTI2N2UzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <b5d0b0f4ceef11c82ef0e12e69045464c29ec5c3-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xfcmp-000000001ma-2Qd4
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: env_set: Clear the
 temporary copies of an env value
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Hansaem Wi \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: hansaemw@gmail.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: "Hansaem Wi \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7997365739942149944=="
X-Spam-Status: No, score=-3.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7997365739942149944==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="0+xtiz4Yt08="; charset=UTF-8

--0+xtiz4Yt08=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering, R=C4=83zv=
an Cojocaru=2E

Hansaem Wi has posted comments on this change by Hansaem Wi=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2449?usp=3Demail )

Change=
 subject: env_set: Clear the temporary copies of an env value
=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1:

(1 comment=
)

Patch Set 2: str and val_tmp are no longer const and the casts are gone=
=2E val_tmp is now made with string_alloc() and string_mod() (what string_m=
od_const() does internally), str was already char * from construct_name_val=
ue()=2E Builds without warnings with gcc and clang (--enable-werror), unit =
tests pass=2E

File src/openvpn/env_set=2Ec:

https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2449/comment/8d878323_6c271f78?usp=3Demail :
PS1, Line 382:  =
       secure_memzero((char *)val_tmp, strlen(val_tmp));
> it seems a bit w=
eird to declare the pointers as `const` first, and then cast away the const=
 when cle [=E2=80=A6]
Done in PS2=2E



-- 
To view, visit https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2449?usp=3Demail
To unsubscribe, or for help w=
riting mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dem=
ail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: mas=
ter
Gerrit-Change-Id: Ief6cb27f745adf127847bc1966732b702ba267e3
Gerrit-Chan=
ge-Number: 2449
Gerrit-PatchSet: 1
Gerrit-Owner: Hansaem Wi <hansaemw@gmail=
=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-R=
eviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: R=C4=83zva=
n Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@=
lists=2Esourceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@=
mailbox=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
=
Gerrit-Attention: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Comment-Dat=
e: Mon, 21 Dec 2026 12:46:35 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Label=
s: No
Comment-In-Reply-To: Gert Doering <gert@greenie=2Emuc=2Ede>

--0+xtiz4Yt08=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering, R=C4=83zvan Cojocaru=2E <=
/p>
<p>Hansaem Wi has posted comments on this change by Hansaem Wi=2E</p><p=
 class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">P=
atch Set 2: str and val_tmp are no longer const and the casts are gone=2E v=
al_tmp is now made with string_alloc() and string_mod() (what string_mod_co=
nst() does internally), str was already char * from construct_name_value()=
=2E Builds without warnings with gcc and clang (--enable-werror), unit test=
s pass=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2449?=
usp=3Demail">View Change</a></p><p>1 comment:</p><ul style=3D"list-style: n=
one; padding: 0;"><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/=
env_set=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"ma=
rgin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"=
https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2449/comment/8d878323_6c271f78?u=
sp=3Demail">Patch Set #1, Line 382:</a> <code style=3D"font-family:monospac=
e,monospace">        secure_memzero((char *)val_tmp, strlen(val_tmp));</cod=
e></p><p><blockquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; =
padding: 0 10px;">it seems a bit weird to declare the pointers as `const` f=
irst, and then cast away the const when cle [=E2=80=A6]</blockquote></p><p =
class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Do=
ne in PS2=2E</p></li></ul></li></ul><p>To view, visit <a href=3D"https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/2449?usp=3Demail">change 2449</a>=2E To un=
subscribe, or for help writing mail filters, visit <a href=3D"https://gerri=
t=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope i=
temtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"act=
ion" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" hre=
f=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2449?usp=3Demail"/><meta it=
emprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"displa=
y:none"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"> Ge=
rrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: ma=
ster </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ief6cb27f745adf1=
27847bc1966732b702ba267e3 </div>
<div style=3D"display:none"> Gerrit-Change=
-Number: 2449 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>=

<div style=3D"display:none"> Gerrit-Owner: Hansaem Wi &lt;hansaemw@gmail=
=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwab=
e &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Ge=
rrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mail=
box=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel =
&lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&g=
t; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;a=
rne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-At=
tention: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"=
display:none"> Gerrit-Comment-Date: Mon, 21 Dec 2026 12:46:35 +0000 </div>
=
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"d=
isplay:none"> Gerrit-Has-Labels: No </div>
<div style=3D"display:none"> Com=
ment-In-Reply-To: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>

</bo=
dy></html>
--0+xtiz4Yt08=--


--===============7997365739942149944==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7997365739942149944==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7997365739942149944==--

