Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D00CA606A31A
	for <openvpn-devel@archiver.kernel.org>; Fri, 25 Dec 2026 14:24:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=cROf7+pO;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=R+uukqPf;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=hcRFBURS;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=bz8DYv1/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8jxSWY0yHWaGzS5tGBZAv3XfFsKqET7+0KrTPDVHd3A=; b=cROf7+pORVS4cGenJztQiNNWPy
	bnryDFi4LhlqeJei3UoDAfkhHJpfzUrXkCeXlM0lOueqH92kMfUILZwrvzAT5+QRs7fVG/IMMipEH
	5VSHHka8W9TmsT0u317Ri4Bd+o9n+1dKzPeSUiHPp1J8Zcyuu4+hwplODc1TZ69BTN3o=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xh6E1-000000003fU-0zIk;
	Fri, 25 Dec 2026 14:24:53 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xh6E0-000000003fN-0hPa
 for openvpn-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 14:24:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=W2tdkt5jt51TH1hAJQUun99ey1Md+a0i/wVzvmmVPeQ=; b=R+uukqPfSrwYuH79S+i9VpsRj9
 /R/ru0/Pai/X/G72o/fVasqbEQP6IaPuwKO2SW3TVf56rI3DRXA5Bv9muokyKrZDhHkcM77804Frl
 6wn21Wq7nP6P30DzuQkFSUmho19nn80UnMvRFFQbu1VgeagNX913ly7Mxx5N/EgvZDRE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=W2tdkt5jt51TH1hAJQUun99ey1Md+a0i/wVzvmmVPeQ=; b=hcRFBURScs0SDdQpYKBRm1Vqqv
 xqIj2CqLvcKtvjDHdSuL9eE1m4eHezEFAOPGNhytJyLvF/PvvN/pzQz/VrIU2UZLRANrOQ1Q9ogZd
 1gYtHaw6JMiH0bTQZ6P3v/X7BmhV9zBLwhTdtWSaIKqh2/dqNszxuZrr9kC5M0vei62A=;
Received: from mail-wm1-f45.google.com ([209.85.128.45])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xh6Dz-000000002GY-1j5X for openvpn-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 14:24:52 +0000
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so30649545e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 25 Dec 2026 06:24:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798208685; x=1798813485; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=W2tdkt5jt51TH1hAJQUun99ey1Md+a0i/wVzvmmVPeQ=;
 b=bz8DYv1/Q6jk4UsRMhfJ0UI56F/H5ldouqeJJbCaqM4NJ6bYLWpgI0WMDjpf5rSglH
 3lw4IwIXtDRMhwtcycPd9NfC+hZmI4tqsGF/pYynr6WFFdZfUQWwNXPaHQDm3cL9MbRY
 B3Z1Mc0I7/EsrPGHxsa4RwzBU+hNPA1AdF68HT8rybo7qrv6gB4bLT7n8TTZ7SJSbPsT
 TMJ3oZgGoKIRPsjkeH0aSjed7MOKzY8ybI8rCnbzcs3UU9B1r8YYxrZ8U0Ajn4zYqHwR
 fEX6rV7diwWWHWl0q43gyQz9CU4kLUigT2Wu60AJYEnvN6lmwTa5kokcVHw3fMkQtwiT
 al+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798208685; x=1798813485;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=W2tdkt5jt51TH1hAJQUun99ey1Md+a0i/wVzvmmVPeQ=;
 b=m+7hfxV2IzvilmtPV6e/ESXRAino/yq7YJJfgNecydHHHAxf6Gdh/23Iz1F2Su6y0h
 NAE4LcxkKN+IaThVtrPwARnPIwvB94eFi0RK6/xKanBdTSRaWvNzx0lf3SBntVqd/gyV
 xyX8By+5CB405cBoAjLL28LM9W6jQ/wvHTLAPtE2a3i/xRRkb51VzEiAZb+NO7F5oW+C
 CQWSvPe0+nXCcewuKa8UBpHE0At4mNhtIO4Yh9tzoRpCyz/3Sy49J3Gdewgi9tsxMJ9b
 V8x461cYTy3m7Nq81q6CF5osObQTHvP0MhVAkXuYuCMaKv/uRhbdpLuFITNvJ+0HmrkA
 FuqA==
X-Forwarded-Encrypted: i=1;
 AL+hErF3JigkxS1Q//ae6sWnGDwnRnzEj4tSiTf/NMSXH6KhtvbfWqjh5x2MjODQrSFYXOyFrJ3aE8cZlUtKdRrV@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEtLy/jtw4iDZWVjTJvO8ynI/9fp6JOIxA37bbJECsm5ayJPmYl
 SsAofenUn90UFZB0jvgu+HpEee5LFckynEncjy5hjNq1SsL8Bh+gVVCLkwoiGR2O0kp6uX2ljGI
 w5MkDKoA72pIZ6z0zS7eCXHSNC94FXSN5Dqen9hAPTzsa7kx3ocyyKTLke5dm3sTF5IwVg7zmhf
 pDY/+JKg==
X-Gm-Gg: AZFdTZdoWeyvQR75Eow1Lt0El2Qj77rF4fehqWVAZkLZGEGoirye/XSBMcW11my0fr5
 XSTNtxY+c0rngVAzAzTY3PpYwJb/7PJZ+h8bw9xGGR1ohS87TnEMAg2ekTdVa5MEhfnGfmex0tK
 c2lm0pdDTNt5irHwd/rLFAVAe68FJIIcpcMAttKceGW1CHmbw/ZDrEFBAUIbNvq5Q7L5bwDAie2
 VIATCbCEU/fR0SYP06FUvlIQbvmzsSir8YZFrMQwHzLJMTTuDuRyykXhS/2sOfJ32+A3gwh46Hu
 NqI1M6ygh/ZtL9KCPY04dQdI84x9bwXDEAZq9I9/FBhUVfMN6oNnwWY1DMpN5X9k0dXRq9pFDkr
 yL40gg/R5i12nnmK4ba4PjX/24DAULWOh84R6pKyfML/cdAMq4L+NFf0DC5BjbrF4BsR83vMD57
 8qHvn4vC40NtTgdjVPNI757XX5Xh+8BrR4vkrFlIgaeynvMlbyIMKi5Gy7cDv8RFApRmSpOc3oj
 Gt/F+bWtfidq1l1zPCLo5ON3x72jPGUgxcdA4CiYyCyAgl1cT+1rM6YOIz1BLDbsBUPskk7IgJI
 xvtTwsG3iruRycKZ8GDPRkmp105OpTgJIQsxf0zqfDwUKJNz6fGnMztBDN+g2LkBm0TYcVu30FA
 fDEAYVZcREDmB0uuNwhrA4iWZvBc9JX9Cv0JWKw9D5QXY5cq2IdKqU7YBvwlDEv0wxFUHqgeA6h
 DnHDNL5/RjOGSOrwO+FrqBN7RbnvLW/P+YLt2eNg==
X-Received: by 2002:a05:600c:a11a:b0:4bd:7f96:5eff with SMTP id
 5b1f17b1804b1-4bdcf8914f9mr153278155e9.10.1798208684643; 
 Fri, 25 Dec 2026 06:24:44 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5598671sm457513835e9.9.2026.12.25.06.24.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 06:24:44 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 25 Dec 2026 14:24:43 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I13a916207869a84b609909497eb7090517824226
X-Gerrit-Change-Number: 2478
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2478?usp=email>
X-Gerrit-Commit: 9bdea7ad428fcb8a639e1d497e6f3603baaf9753
X-Gerrit-Comment-Date: Fri, 25 Dec 2026 14:24:43 +0000
In-Reply-To: <gerrit.1798206914000.I13a916207869a84b609909497eb7090517824226@gerrit.openvpn.net>
References: <gerrit.1798206914000.I13a916207869a84b609909497eb7090517824226@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MjA2OTE0MDAwLkkxM2E5MTYyMDc4NjlhODRiNjA5OTA5NDk3ZWI3MDkwNTE3ODI0MjI2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <15b3d8cd80c17b050ae03788490234db68c2aeb5-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xh6Dz-000000002GY-1j5X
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
From: "Arne Schwabe \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Arne Schwabe \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============2408916008380880619=="
X-Spam-Status: No, score=-3.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2408916008380880619==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="/5CZKmu0xfg="; charset=UTF-8

--/5CZKmu0xfg=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: R=C4=83zvan Cojocaru=2E

Arne Schwabe=
 has posted comments on this change by Arne Schwabe=2E ( https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2478?usp=3Demail )

Change subject: Do not allow c=
ompress migrate to be pushed
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E


Patch Set 2:

(2 comments)

Commit Message:

https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2478/comment/31f145a6_33d0e7a2?usp=3Demail :=

PS1, Line 10: can force a client into decompressing compressed packet  whe=
n it should
> Typo: should say "packets" (plural) here=2E
Done


File src/o=
penvpn/options=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2478/commen=
t/310184a3_4a64e184?usp=3Demail :
PS1, Line 6776:             VERIFY_PERMIS=
SION(OPT_P_GENERAL);
> This also breaks ccd (which may be fine?)=2E [=E2=80=
=A6]
Yeah=2E This was never tested or intended to go into a ccd instance=2E=
 It might work but I think we should spend time on supporting that edge cas=
e



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2478?usp=
=3Demail
To unsubscribe, or for help writing mail filters, visit https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerr=
it-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I13a916207869a8=
4b609909497eb7090517824226
Gerrit-Change-Number: 2478
Gerrit-PatchSet: 2
Ge=
rrit-Owner: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: R=C4=83zva=
n Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@=
lists=2Esourceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@=
mailbox=2Eorg>
Gerrit-Comment-Date: Fri, 25 Dec 2026 14:24:43 +0000
Gerrit-=
HasComments: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To: R=C4=83zvan Coj=
ocaru <razvanc@mailbox=2Eorg>

--/5CZKmu0xfg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: R=C4=83zvan Cojocaru=2E </p>
<p>Arne Schwabe has post=
ed comments on this change by Arne Schwabe=2E</p><p><a href=3D"https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2478?usp=3Demail">View Change</a></p><p>2 co=
mments:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin:=
 0; padding: 0;"><p>Commit Message:</p><ul style=3D"list-style: none; paddi=
ng: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bo=
ttom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2478/comm=
ent/31f145a6_33d0e7a2?usp=3Demail">Patch Set #1, Line 10:</a> <code style=
=3D"font-family:monospace,monospace">can force a client into decompressing =
compressed packet  when it should</code></p><p><blockquote style=3D"border-=
left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">Typo: should say &q=
uot;packets&quot; (plural) here=2E</blockquote></p><p class=3D"blocks" styl=
e=3D"white-space: pre-wrap; word-wrap: break-word;">Done</p></li></ul></li>=
<li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/options=2Ec:</p><u=
l style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: =
0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2478/comment/310184a3_4a64e184?usp=3Demail">Patch =
Set #1, Line 6776:</a> <code style=3D"font-family:monospace,monospace">    =
        VERIFY_PERMISSION(OPT_P_GENERAL);</code></p><p><blockquote style=3D=
"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">This also b=
reaks ccd (which may be fine?)=2E [=E2=80=A6]</blockquote></p><p class=3D"b=
locks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Yeah=2E This=
 was never tested or intended to go into a ccd instance=2E It might work bu=
t I think we should spend time on supporting that edge case</p></li></ul></=
li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2478?usp=3Demail">change 2478</a>=2E To unsubscribe, or for help writi=
ng mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?u=
sp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eo=
rg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://sche=
ma=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/2478?usp=3Demail"/><meta itemprop=3D"name" content=3D"V=
iew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType:=
 comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>=

<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"di=
splay:none"> Gerrit-Change-Id: I13a916207869a84b609909497eb7090517824226 </=
div>
<div style=3D"display:none"> Gerrit-Change-Number: 2478 </div>
<div st=
yle=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"=
> Gerrit-Owner: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div=
 style=3D"display:none"> Gerrit-CC: R=C4=83zvan Cojocaru &lt;razvanc@mailbo=
x=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &l=
t;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:=
none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;=
 </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Fri, 25 Dec 2026 =
14:24:43 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes =
</div>
<div style=3D"display:none"> Gerrit-Has-Labels: No </div>
<div style=
=3D"display:none"> Comment-In-Reply-To: R=C4=83zvan Cojocaru &lt;razvanc@ma=
ilbox=2Eorg&gt; </div>

</body></html>
--/5CZKmu0xfg=--


--===============2408916008380880619==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2408916008380880619==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2408916008380880619==--

