Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 526E3606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:34:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=XIlsjWC4;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=g2gWbIxQ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=LPub1RCT;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=PdLThiE7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PRo/1a1M5LH+BSDrPNY5EayoSFXB13VYaHPt+CNZo9w=; b=XIlsjWC4+Amw+ndt5yS4mhkI3Y
	TEcQbDVk5wpFVTngYinxWvmAp/2w1j/vXxgE6G/Us9SNZVYuemI8hK+ZKVLpIR6oZoyBZMWF++lvD
	ZIUT5bMXblPnQzVddfRGWNVTSu5pQ8F70gcFHhNMsfBV76E1CgHfLwTPdo7gLaW5Srlc=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXwqE-000000000of-3pd8;
	Mon, 30 Nov 2026 08:34:30 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXwqD-000000000oX-3Vbo
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 08:34:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Ci74UMHdc3yxkmjHRftuhuSDjE6YysPB+DxjqSV3+4w=; b=g2gWbIxQ8inO6K5jwHSiZT/SQU
 gIbh+D8fdtOuKYrJn4yGrzsdfw1yaAy0+4jsUSX3MUXUSnkmFpDTfgWEC4SF04C23dawSDRKzyl0L
 deYQVqV4u5c+G7M7sffSN0/sLSifceg0Ev3x3BObGpRgvq8bc8Rj0qlmXJ9273nx22TQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Ci74UMHdc3yxkmjHRftuhuSDjE6YysPB+DxjqSV3+4w=; b=LPub1RCTP/rp2W6bOce1jBHdq9
 u464ZnVBxW1fjxMPIJVf6DZg1y6Tw3IrrAqpg52Vv1xEwBOWFQ2VvyMHcG5wOUMBbNcOzXAO4Zkuy
 O6LyvfZJwqFrs4visDghk6MTDuZmiWJ613is4kuApQVKpwQA/a30iLDC4fOHeLvGQ9L0=;
Received: from mail-wm1-f54.google.com ([209.85.128.54])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXwq8-000000005qt-2gI3 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 08:34:29 +0000
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so97047525e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 00:34:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796027658; x=1796632458; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Ci74UMHdc3yxkmjHRftuhuSDjE6YysPB+DxjqSV3+4w=;
 b=PdLThiE7UPlCArcePl0hypSHZE2CXLFsrMm2d6KbfJOSMWEMlPRCz1jhz4u5Du7GUB
 rnhU6lHyTNyQa0KKsyEvq3smFsqmzUNux1NjUS+DSfOJOnIVuncXmN8F4ZG5fucZ5gOc
 n24oZP4Ta0V03k8RcP4pZwy/3XuUR1BJXjJ4A6Ta+E6dMQyYmbLooYHJus97a3Tb3x9p
 JIHc6nqyvULGOgYt8zGMm1uzKCTW6RF9yDpL1OXDSq8Ryu2yQXv/mOCb1dzBZs2aknaQ
 i8tGMQsSci4ddHJBqhclaKVdeEAQVIlLKbfQ145H5RPpLgR9YizYyzdCa3H67aVj6gXt
 1peQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796027658; x=1796632458;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Ci74UMHdc3yxkmjHRftuhuSDjE6YysPB+DxjqSV3+4w=;
 b=HzvkKbhpQjCUYdLShOqgsitdZxfRE0aW2KeJmbVW+cw4J8E+r78HMHjshru0G6QWvd
 YcsQNzQgHZb0ofL6GaQG4noIeJqOpfGkj+VUbe9kB0iavlyELU21BnuAkkj8djNkqfFw
 hB3GSIcRmKFatdozd2/CDlzooW6XNzBOJGukClZhna45Usl3IMgoU1StVn0bbYP3yKqa
 0KTs45nAESyVCsrHKKP5pDck5QGiTJ0z7XGF4a9Z9mB5Eo4DBAyrUtwaiJTSQfHoHjoq
 ijU8eBF0QDEGzWfikU9dY8tIvEqw/pIzlYRwfeOe6o1Pi0ZXfZHwGF0ejEKe3CxpBB2g
 ryAQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGd7xtVCUFpnCBQG9K55OSyAP0IjMCIT+LNllSdwCI6drDoQXW7p8jHE42DrETL8i4ZtMkD2goR5uNyKU6z@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+b2n1vy4brWokzp2pPEkisuVgPfzPbCq1EI0KCpx+b4mLSKHsA
 XZYKKeM6VOqx2rCRhc2I7ds5wVemV4XWxijQNjsEvXOmBGk0SKUj4MghHMuFmoIIiO2Bkk0sVWj
 Y396PHZq/y2Tgmb+/WnDlhDWgAE02dDQwlF5bfLFc6ZmD8KlGyzCnn8iO7K/YiTplU62f
X-Gm-Gg: AZFdTZcJtbNBvavgyTxXjmU+0hdX0dAoIuq08stOdn/VaO0TG2HoQyNx19X50/9Zzoi
 ZaisvxVJeuGNbUGwrRp7O0HoSBvXcYDs6LjP+WCM87AeBsc8+CQdzdWBK9xzYMYQzQqowh9oo+f
 jspsMMnywWKAlI38u7mTLDJwTJW2grZXhLAKOdZv1qIXirvnzIfnYN48IPBCtskKkh4jFNP74q5
 z3QtFwLH5MsSRUNTlWJyzr8ccjunjmfeAlG4dzExP42s3wNtdH5SvR4sqaCgm4Wmhp4Qhyk3sFr
 63+dV0PWuhVpqFu9OvbYQZdWcO2N3aEILx4fL9EcTJBFCAPVUxL520drJVS8iUw7W/S1/PSYmKP
 vt10o3udKSHZXKHiLs/UZoYYrO7QVdLWABXEbNZLpAZIlUbsky9lNA0+bxSbF/HEZF8KwqW0sNY
 tG+krqQGtGaxEEt6nMB/jUNH0P/+cQh2R76UpIfSCvsoaGrjb/JIkhchlyWXfmyb8ZqTR8kHUmk
 VD8Z4kz8e6Aw9VObbZ/LJ1CXT1bSNQZHYLxPLIvpjtln8yN49O+glZxIR9UBuNsmIWXGqNxjRoA
 gl9x4/98sERJPFt+Jrf1kxi+KglxE0Q6vbWhgi1MaOi5WCh+6EXJHscTzHzsSQnU0WuxcnBfdNk
 YhRbJv5iU070e3v0fx74nlbJD1RowBKB0bFVp2aOcAX0MkhemC9mt0dnxcEWzGpQxkrRzYEXPBp
 OcLb2uKrE5i5H71SQ=
X-Received: by 2002:a05:600c:3b8c:b0:4b7:6c16:7b43 with SMTP id
 5b1f17b1804b1-4bb8881d019mr637975495e9.10.1796027657714; 
 Mon, 30 Nov 2026 00:34:17 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884911e3sm1125406285e9.6.2026.11.30.00.34.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 00:34:17 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 08:34:16 +0000
To: Lev Stipakov <lstipakov@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: abandon
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I5ea90594493ab5cb858f7495f773e080b379e8e8
X-Gerrit-Change-Number: 1332
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1332?usp=email>
X-Gerrit-Commit: 5c89829607648f1177649dab0ad395c1bb625509
In-Reply-To: <gerrit.1761818969000.I5ea90594493ab5cb858f7495f773e080b379e8e8@gerrit.openvpn.net>
References: <gerrit.1761818969000.I5ea90594493ab5cb858f7495f773e080b379e8e8@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzYxODE4OTY5MDAwLkk1ZWE5MDU5NDQ5M2FiNWNiODU4Zjc0OTVmNzczZTA4MGIzNzllOGU4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <63f3b88afd4e503e6d55b883025dd75513bfae02-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXwq8-000000005qt-2gI3
Subject: [Openvpn-devel] [S] Change in openvpn[master]: win32: ensure plugin
 dir has the trailing slash
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, selva.nair@gmail.com,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com,
 lstipakov@gmail.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1593787577152006809=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1593787577152006809==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="GznoyMPg4kE="; charset=UTF-8

--GznoyMPg4kE=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has abandoned this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/1332?usp=3Demail )

Change subject: win32: ensure plugin dir ha=
s the trailing slash
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E


Abandoned

This is now obsolete=2E It was superseded by #1736=2E
-=
- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1332?usp=3Dema=
il
To unsubscribe, or for help writing mail filters, visit https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: abandon
Gerrit-P=
roject: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I5ea90594493ab5cb85=
8f7495f773e080b379e8e8
Gerrit-Change-Number: 1332
Gerrit-PatchSet: 2
Gerrit=
-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe =
<arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lich=
tenheld=2Ecom>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerr=
it-CC: Selva Nair <selva=2Enair@gmail=2Ecom>
Gerrit-CC: openvpn-devel <open=
vpn-devel@lists=2Esourceforge=2Enet>

--GznoyMPg4kE=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>abandoned</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/1332?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap">Abandoned

This is now obsolete=2E It was superseded b=
y #1736=2E</div><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/1332?usp=3Demail">change 1332</a>=2E To unsubscribe, or for he=
lp writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/se=
ttings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://sc=
hema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"htt=
p://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/1332?usp=3Demail"/><meta itemprop=3D"name" con=
tent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Mes=
sageType: abandon </div>
<div style=3D"display:none"> Gerrit-Project: openv=
pn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div st=
yle=3D"display:none"> Gerrit-Change-Id: I5ea90594493ab5cb858f7495f773e080b3=
79e8e8 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 1332 </div=
>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"disp=
lay:none"> Gerrit-Owner: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
=
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn=
@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Fra=
nk Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display=
:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div=
>
<div style=3D"display:none"> Gerrit-CC: Selva Nair &lt;selva=2Enair@gmail=
=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt=
;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--GznoyMPg4kE=--


--===============1593787577152006809==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1593787577152006809==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1593787577152006809==--

