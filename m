Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9075C606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:05:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=G6v4nKlQ;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=TWhejIkF;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=dqQtllOR;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=GCqHUaKO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tZCYp25OITZx430kfQzLX685/4g2ZPTVlnNugwI6zX4=; b=G6v4nKlQ+uePN/QPWK+icUnRa1
	G8kbG/GsNiOaDZEvvOJYImIXGwdX1PsmPmBbPfbeVrFDD8scf05cPwkqUmFo9pw6h2a5HD3d+taOl
	ZxtUnDpTDbgd0kwx66iOlVRFp8js6S7fILAX36U1H5PGQ+zju9Rq70FIovZOlJrQGQ6E=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfycc-0000000022V-0r8E;
	Tue, 22 Dec 2026 12:05:38 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfycb-0000000022P-1Qbz
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 12:05:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=IvlSr6cC9RYRsWyYjBDeYCdxSl4Q9lQUJeuO22lgB64=; b=TWhejIkFXTcDMcAEIOV2tJyrBF
 4H9SLX2QPqyTcM6yrgYN/UNpzPOJcDvFPYUW0NxrqoJcSCmWdjSgfantqb7r44WSbqY3Mp5ZmvmmN
 fNE4+Otvlw+Xj+FLRCvMPJ9wyaK+vF+EBUAG4QB8d9bH39AJyufibafcRwqSVu/LGbwg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=IvlSr6cC9RYRsWyYjBDeYCdxSl4Q9lQUJeuO22lgB64=; b=dqQtllORU1/1PeLVEu9+f1KRem
 lNjUbcDtL13vR8MEyPzVCkjhXWK+4HWdrdTzTFmEcE0FArwt+vcPtdGMSSkwA13HXlpUGbOMLItOi
 WUjhDNC+CEVFc+pX4Bd6TmWOCQmxKGaSH6PiBhWhS7HicTXS5h8HLqhaWEO4yCV+TM2s=;
Received: from mail-wr1-f47.google.com ([209.85.221.47])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfyca-000000000xC-1YTo for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 12:05:37 +0000
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4eff2ca98bdso408271f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 04:05:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797941130; x=1798545930; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=IvlSr6cC9RYRsWyYjBDeYCdxSl4Q9lQUJeuO22lgB64=;
 b=GCqHUaKOhC2jkNeKzQnf0PXByyA6GkTWXiSTYhoDexPXyhi6uaABhOT+tYl+SJ9q8D
 R5EPJMHNMUaSKewS+VPRnPYKKpHu1lp6OzBIwyYzT4q3uQaQDww8r4otJJvfuLahDpco
 rLbzD+GTtbFMZ0DT7pdyuQ1fQs2Stq/1I489ygqNYnrn9RLEnG+lNSCek4MElzcHz7oP
 VPa3cdED0n7YjlV87yBZ7h7mvdGQnjfprEmdq6E6XKzOEVo1RDrk32e3GskE7gjSFk/P
 l3WTuvf1NC/AbA2nV1nfvEbSxwlWChc+/mmWG4ENeXXZPuAciRDpil+t/7h3uKqYe7/S
 GEog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797941130; x=1798545930;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=IvlSr6cC9RYRsWyYjBDeYCdxSl4Q9lQUJeuO22lgB64=;
 b=F//zBDaidni/OBUHqe2xWah01HjuVXQhHdPR947Yeo6nCksfl7RbTheiIFB8bJQn04
 e0wDt3o3Rba76gu2t9KvDknbDlNPNAAQyflJWl2GoHqKqUK/OkSpjcjVhTb4RODBf0mx
 iepvikfRjyZLNqR0ykp/AriWq/H1BKNxU2rFLvAQcibpXl/tBhnisHkUBt5bsmxmA9Ul
 eMwwjEuGtVaPHBA8kPs3BgQLED7yu+S10LizMOLaOTaJLh/JagBd5mtas7Yu1i0a+8wO
 Tsg3/jMGOrqJZ/gc+2FEhJv/l+MtfCWr6xJ1XoQRMt/Wtl6reGbttmIQSbFO9kyhZ4bB
 JhqA==
X-Forwarded-Encrypted: i=1;
 AL+hErGjje+qZfc6WSwpUcwvRLaZirDCOr4VHG++cwLJTrfIN005SKYvMXyylAfSkKXCIEfD7F7s1rCImiZxU7ae@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHkGup7nHa5rNYROlaFkLC1H7Ho1YDKqFus2XZb6stmSHAmF3u1
 oCDAlI9pKwHwDAwpIkXzcQyz5Flyvfo1QQE7SlCk49BYRjLO03M8QQPQWCABsmU+u5fZN/2Ds0T
 tXbRyodZQ1MVoOwMQXbxIVyoiOfoi8yuggJtdRCLnxx4F5nKJixTFNvYZ/O4WcSgJ5HTt
X-Gm-Gg: AZFdTZeCsEwrB3f6DMjz7m2ySDYX4bJyD83UCjGdCSgtA+IjdiLxp1o0ocu7RRRMNhZ
 N2Yf81xz82LalBDiofnEEr2n6ZG5/uVFWy2X9jOalpssoEutLYi+9/la12EIuYjV1BFmhzIxyuf
 +BJ+oddUBuFnftBQmfgHljVgDvCXq3F8gXh/PwK4KHWXHs2uLXkERPt3SkQGVxvZX5CffXZBBpF
 AeEqD7VfJ4hmK75ouWmEK3nUeHwCoRqMQlxgMgNe5hmdQLmrq2Hx2mAPAVvgPdPVa8nZV8waRsx
 EgFyA5w53n6O2R4xZrawvMXL4+xv3xyAQH+GniDVE9Ti8VcJAVyUQJAPOIkgf6NfREjXQoWcfaX
 eDH96LQ30SGds+xgcz1bL06QIZFTKhWGqPIqyyyjjepsTucZK3Pov55u8w1xI0kCXTTJxhsnFB+
 Qu5D2uxm8ntPAhL7vKKwF8Ewvq/+vRbdG2r45S3GjEaYVdWBYTWFpHXHn/g5Aw19TsF4wB3Pg1j
 AOrQ/1UHUhw3lbYnP13u2BY3CErbInfh5+5VEqo/XV+zwRcMl+WpHxTvoETmeSWqBs5547stNHl
 olLTYpvlUdSwlXdGSxG1GPqNySGP6uMsWckPL5SpluCXNKMyTaBy4rwzywKCnq+JD4I0GjiKx3B
 eq4Qo5Ngy7tVTI3ltvylIlkviBWQLWEdmMOQ7qNwpIGZ+/MAEtzG76qIb7hoXEJZ7yW0CaV3jtj
 SoN5ovAYgtj302vDV7+A9H90NVW3fkpSq5y/ZELJD4nf5nq3kUn4OzAazWpb5S
X-Received: by 2002:a5d:4851:0:b0:4ef:e4e8:3243 with SMTP id
 ffacd0b85a97d-4f00def1008mr2325050f8f.35.1797941129532; 
 Tue, 22 Dec 2026 04:05:29 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef510accc5sm23595116f8f.59.2026.12.22.04.05.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 04:05:29 -0800 (PST)
X-Google-Original-From: "Steffan Karger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 12:05:28 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: deleteVote
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I4b07dbc6ad1f29021e1be4766500f4d291bbadc6
X-Gerrit-Change-Number: 2180
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2180?usp=email>
X-Gerrit-Commit: ad8b17edc768df8c9598070afcb4972e2fac0de0
In-Reply-To: <gerrit.1794489219000.I4b07dbc6ad1f29021e1be4766500f4d291bbadc6@gerrit.openvpn.net>
References: <gerrit.1794489219000.I4b07dbc6ad1f29021e1be4766500f4d291bbadc6@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0NDg5MjE5MDAwLkk0YjA3ZGJjNmFkMWYyOTAyMWUxYmU0NzY2NTAwZjRkMjkxYmJhZGM2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <114dd50fb70c27bc9481efcdc232d853316ec7f4-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfyca-000000000xC-1YTo
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Free address lists
 by DNS cache ownership, not --preresolve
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
Reply-To: steffan@karger.me, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Steffan Karger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7138206610854990125=="
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7138206610854990125==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="8zJ/KgfJ3Rg="; charset=UTF-8

--8zJ/KgfJ3Rg=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Steffan Karger has removed a vote from this change=2E ( https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2180?usp=3Demail )


Change subject: Free address=
 lists by DNS cache ownership, not --preresolve
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Removed Code-Review+2 by Steffan Karger=
 <steffan@karger=2Eme>
-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2180?usp=3Demail
To unsubscribe, or for help writing mail filters=
, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Message=
Type: deleteVote
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Chang=
e-Id: I4b07dbc6ad1f29021e1be4766500f4d291bbadc6
Gerrit-Change-Number: 2180
=
Gerrit-PatchSet: 2
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eor=
g>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Review=
er: Steffan Karger <steffan@karger=2Eme>
Gerrit-CC: openvpn-devel <openvpn-=
devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <ra=
zvanc@mailbox=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>

--8zJ/KgfJ3Rg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Steffan=
 Karger <strong>removed a vote</strong> from this change=2E</p><p><a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2180?usp=3Demail">View Chang=
e</a></p><div style=3D"white-space:pre-wrap">Removed Code-Review+2 by Steff=
an Karger &lt;steffan@karger=2Eme&gt;</div><p>To view, visit <a href=3D"htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2180?usp=3Demail">change 2180</a>=
=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div it=
emscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itempr=
op=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D=
"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2180?usp=3Demail"/=
><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=
=3D"display:none"> Gerrit-MessageType: deleteVote </div>
<div style=3D"disp=
lay:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerr=
it-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I4b=
07dbc6ad1f29021e1be4766500f4d291bbadc6 </div>
<div style=3D"display:none"> =
Gerrit-Change-Number: 2180 </div>
<div style=3D"display:none"> Gerrit-Patch=
Set: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojoca=
ru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit=
-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Reviewer: Steffan Karger &lt;steffan@karger=2Eme=
&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openv=
pn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> =
Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>=

<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openv=
pn@rfc2549=2Eorg&gt; </div>

</body></html>
--8zJ/KgfJ3Rg=--


--===============7138206610854990125==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7138206610854990125==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7138206610854990125==--

