Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CF68606A320
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 18:25:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=RTNeus1G;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=hIyWw2RB;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=f0UZsOBh;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Fz0HkJwy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9k2CVbBoaEUe214D2cYLsM8iYFVm2S01DD1CfX/OBh4=; b=RTNeus1GYPPR4y/mAGzN37WK7Z
	/slone74GfO7qYrThMLcAHgal7F39uue7XLcoyGt8pg7vx8cZjpXjEqIv7WqiBTmoVB2aJiNKJJ5b
	wovpMaaySMmDTbXrif0sLSQGzWxmbByfcJMblwUnsD86U4ANdemT43dZrR+W2G0MBVRw=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY643-000000004Xi-3Ngm;
	Mon, 30 Nov 2026 18:25:23 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY642-000000004Xc-06FS
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 18:25:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=zVWvYATaNYZbSlAUd1o5ZQ87y5X8Ced1Z8Tk6lMz2aY=; b=hIyWw2RBpPWm3ycn8uPUUKQBpc
 oAXLK+AOngHS55oWzC+S1qQMBBIKLipAnZv2VY2UOSDAHYfs2FJukoXa3kHs9FaqgW37KVTlCJQUO
 ptuCrivKuO/ZrCQd3Sf/6+MUo/ButSiX7JXvasoPza3pHi3Otw4yXBUztinQCK3+4mE4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=zVWvYATaNYZbSlAUd1o5ZQ87y5X8Ced1Z8Tk6lMz2aY=; b=f0UZsOBhoOHyFS7NlVnZlcV9Pd
 Zp+MvNXbzNYRS/VKMS+8abDnPpkYZGFFWKw1P98ANLy9JtaX/iPKG7uFv7C2Xq3Rz8Li8E7F0IFuz
 /KNTP/styzaPTlN+nXaZKnDlruF6bQoWWy3qeutgfLt8rXWHCwaztftsTh4PvWDgMFMs=;
Received: from mail-wr1-f48.google.com ([209.85.221.48])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY640-000000007I2-1cyf for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 18:25:21 +0000
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-492690dd5daso8436077f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 10:25:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796063114; x=1796667914; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=zVWvYATaNYZbSlAUd1o5ZQ87y5X8Ced1Z8Tk6lMz2aY=;
 b=Fz0HkJwyYlJGDD7wRsa5A1FwuvfZ8v2BA15hlfq7wNHMdwEpJL8AFeFaCpL8eljOib
 ZduTmQC2dBIZVH9iA/mfWjdz9voTf+7Ta3XdBdO+T01TkYD34Vc/Uez4gz2ZCjt15uTa
 xDT4QZbRoZcooquwp4Ny3P9+u4fsdNkxQVl2F/dr5QveCc/FARRCM0gzIM5SavbC4VZG
 KGrU44E/XULoe5kJspV/OWmbsv9KoAplrwSZdOUKqiu2mPBmVRSTJMLc2jlhsWYQxqss
 /ZiSN0XZ9AD41iW7zpH4rZOmeFhFnafi8BjJf9dBjAu4Rh7VNVFGL/NYCaL2VMA/mRoo
 g0ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796063114; x=1796667914;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=zVWvYATaNYZbSlAUd1o5ZQ87y5X8Ced1Z8Tk6lMz2aY=;
 b=iTy3bBBmr/MfQIpk4DIUeWzEmSVTEEjZW72YtHXWcOBDhe2fISbbr8SmNMIi2Q2aiI
 HOHLKDnz9ZP6a9RZyM4EUcW+0qDtgt0L1m1Ewavs1IJ8TXC4YH+aHQDTkN6nxUPQhNtG
 MQN/SmSzigRJREiot2Z+oykA/2qCOHekI3sHRsl76T4BC+wpCtfBTG67Nach722QaoD/
 Vgui8WIDLYD5kaDgAzLms1FvYsy6vmOWp794o3jhrTdMxitFGnw5+4EJ0NgaZh8zEftD
 E9PTtIpRai4A9bIZj4w8e4JIRWZbfns//Z3loNRzdtvXVyQrQJpOnCIfJ2JWRCRzaLOq
 qCQw==
X-Forwarded-Encrypted: i=1;
 AL+hErESShvSk4vPilR6g3xeIC+T9Dtx5BlGETHLhW3APcZL5Lymc4MgxQi8H3M4Fooq+HZ4baQ6sBGOtcZggjC7@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8a5hcKrdgcuRf7MqhYVqshuDe1grBITORpa2s5Fzhlnk6Aw/MT
 FwhQUII0kmflizaAifAVEmkLClU+bcf4z9LrlTx+xMepDV1DMD8+0WXnjevKWmD+EGtElbRL3aB
 iDiaqJvQQRDxdxiEw/V63GUTHwLvSsn7nojJxvKDYN35rJZk8iPGXMAW3VjujOo15pnJN
X-Gm-Gg: AZFdTZd7FfiM+kj28dc8yFWu2qUZPYAXQG2qcnonmiE7kBK8eem1EPw78jkR0lgzld8
 fMY/rYZ8rb2sbffDTDgYrDQuuRAqzsrnylOxhFaeJij9MWtl7ExBbBcUdnREM0wQJUOyHWGrHel
 Bd4CGjSTjBW9MCaHSfAdnKXH+dEP1ja6eC49gULkwwLhgBO79aXEqMeFeN81Xga3faBIIyvC6eP
 jOOt3vREcNw/l7/OHidf3ZQKy4KesDi74gp9LN3X0MgWPLUV3iTT8MeIZ06yfOTOP2MggooxxbS
 cgq1UikQT0ffp1dS3EjFrGTDG5+gNAuW8BUWVW0u0tj0GzAp1qCvcTnCOwoBnmf1TqwxMqlRFPj
 EcSZ4Rwf+ZYbM3GOCP7bCbTbbKkCeSETjv4ajRmOhqBU88poT25Uf2H5M74WRIKdNCPyHnBukh8
 8BuVOsI9njWGwukGli1HcEVl/PNFxNVQ1bj24TCSNoabLRrOGrv6kx5xlgwHM1eItEB9NdiaBs8
 7UpPx5GG6hY2sYqKN/CQYgAhs9DiHJ56A+49YqHqWiscL0Nm7YNY16Sq9nzAzXtgUXwZxi62rnu
 S9wbFUQRxEPkFYpmKk08b95EwQjQ9rY3jTaBAYdrMeids3EEHZfit0OK24f/uORFKncU0Uvwtvd
 dMNvrBNYGPTdKocR0etJbFWBuKtodPLv3KUda52Bqfhlj7E+gqvdmOaIvwRGZtV3g7peNXamst1
 9Jc5FTah6zmFOQdBs=
X-Received: by 2002:a05:600c:a087:b0:4a2:5267:3cd4 with SMTP id
 5b1f17b1804b1-4bb887c9fbamr726614755e9.3.1796063113619; 
 Mon, 30 Nov 2026 10:25:13 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb8526cbd0sm1278076895e9.0.2026.11.30.10.25.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 10:25:13 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 18:25:11 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ie0d772af38b66799499b1b5729915ed77c438441
X-Gerrit-Change-Number: 2348
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2348?usp=email>
X-Gerrit-Commit: 8b8786bbf9cdcb7d8330cf1d4cfc1c627c736d46
X-Gerrit-Comment-Date: Mon, 30 Nov 2026 18:25:11 +0000
In-Reply-To: <gerrit.1795675637000.Ie0d772af38b66799499b1b5729915ed77c438441@gerrit.openvpn.net>
References: <gerrit.1795675637000.Ie0d772af38b66799499b1b5729915ed77c438441@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1Njc1NjM3MDAwLkllMGQ3NzJhZjM4YjY2Nzk5NDk5YjFiNTcyOTkxNWVkNzdjNDM4NDQxQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <8d6769f79afb2f18ceeb2119820b17ba59fb2d9f-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xY640-000000007I2-1cyf
Subject: [Openvpn-devel] [L] Change in openvpn[master]: dns: pass dns vars
 to the updown runner via pipe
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
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, abcderyscreenprinting@gmail.com,
 heiko@ist.eigentlich.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>,
 Deri Haerudi <abcderyscreenprinting@gmail.com>
Content-Type: multipart/mixed; boundary="===============7149190467039318682=="
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7149190467039318682==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="L5/MJd1W6v4="; charset=UTF-8

--L5/MJd1W6v4=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Heiko Hund=2E

Gert Doe=
ring has posted comments on this change by Heiko Hund=2E ( https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2348?usp=3Demail )

Change subject: dns: pass =
dns vars to the updown runner via pipe
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 3:

(1 comment)

Patchset:

PS3: 
just=
 for the record - a blank line sneaked into the commit message, and gerrit =
did not recognize the push anymore=2E  This is now in master, as commit a3e=
4eca3f9f3913a6335bcfb7c8b23fb909476c4, it's just not properly displayed her=
e (yet)



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/23=
48?usp=3Demail
To unsubscribe, or for help writing mail filters, visit http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: commen=
t
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ie0d772af=
38b66799499b1b5729915ed77c438441
Gerrit-Change-Number: 2348
Gerrit-PatchSet=
: 3
Gerrit-Owner: Heiko Hund <heiko@ist=2Eeigentlich=2Enet>
Gerrit-Reviewer=
: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Deri Haerudi <=
abcderyscreenprinting@gmail=2Ecom>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <r=
azvanc@mailbox=2Eorg>
Gerrit-CC: Gert Doering <gert@greenie=2Emuc=2Ede>
Ger=
rit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Atte=
ntion: Heiko Hund <heiko@ist=2Eeigentlich=2Enet>
Gerrit-Attention: Arne Sch=
wabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Mon, 30 Nov 2026 18:=
25:11 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No

--L5/MJd1W6v4=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Heiko Hund=2E </p>
<p>Gert Doering has =
posted comments on this change by Heiko Hund=2E</p><p><a href=3D"https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/2348?usp=3Demail">View Change</a></p><p>1 =
comment:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin=
: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; padding: 0=
;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom:=
 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2348?tab=3Dcom=
ments&amp;usp=3Demail">Patch Set #3:</a> </p><p class=3D"blocks" style=3D"w=
hite-space: pre-wrap; word-wrap: break-word;">just for the record - a blank=
 line sneaked into the commit message, and gerrit did not recognize the pus=
h anymore=2E  This is now in master, as commit a3e4eca3f9f3913a6335bcfb7c8b=
23fb909476c4, it&#39;s just not properly displayed here (yet)</p></li></ul>=
</li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2348?usp=3Demail">change 2348</a>=2E To unsubscribe, or for help wri=
ting mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings=
?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=
=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://=
schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2348?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn <=
/div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: Ie0d772af38b66799499b1b5729915ed77c438=
441 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2348 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display=
:none"> Gerrit-Owner: Heiko Hund &lt;heiko@ist=2Eeigentlich=2Enet&gt; </div=
>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openv=
pn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: D=
eri Haerudi &lt;abcderyscreenprinting@gmail=2Ecom&gt; </div>
<div style=3D"=
display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2E=
org&gt; </div>
<div style=3D"display:none"> Gerrit-CC: Gert Doering &lt;ger=
t@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-CC: ope=
nvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Attention: Heiko Hund &lt;heiko@ist=2Eeigentlich=
=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwa=
be &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> G=
errit-Comment-Date: Mon, 30 Nov 2026 18:25:11 +0000 </div>
<div style=3D"di=
splay:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Ge=
rrit-Has-Labels: No </div>

</body></html>
--L5/MJd1W6v4=--


--===============7149190467039318682==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7149190467039318682==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7149190467039318682==--

