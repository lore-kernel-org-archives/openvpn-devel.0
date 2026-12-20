Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52BB5606A31A
	for <openvpn-devel@archiver.kernel.org>; Sun, 20 Dec 2026 13:05:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Ec2CTuaO;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Flx+qdec;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=NSk2aPkS;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=blnv3FLh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GW0zK0wvcwYJxpozj9yb9pzQmU+54CedbzmNtM5By40=; b=Ec2CTuaOcz9S0/g8IkRIJCRcel
	4R8vrfiewzuztqbzPxAw4D8UFmN9m9IZtn02FPFUk073f9wyMw55eNHvZnLAbVyGqKSv0T2mKMQOV
	l7gDAnlq4TtKNU3h6xd8uO6DWWpmhezYh0Vtmk66+8w2b7TeTejK5TEoZWmwiQkZBhKM=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfGb6-00000000820-3UTA;
	Sun, 20 Dec 2026 13:05:08 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfGb5-0000000081t-1tq0
 for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 13:05:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=1Wlp8Nvw1NetZsBFh0aMWcBT+hF2bE8RC/Hy/Br243E=; b=Flx+qdecD0PzHChI7Z8RQf0Ahr
 RUK4fho58Lb1zwFPe6GNs1c9EmuFzZZtgpB+0ZtGbKUMweS+ORh8aa0/C97ur4broChmLDYRMOcc1
 iGcrc44PO8VmCVCy2hwNK4Ubpgv6TF0MhiNw531mVaqDKi/SkR9yzvEJO2QzRVLbs0iM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=1Wlp8Nvw1NetZsBFh0aMWcBT+hF2bE8RC/Hy/Br243E=; b=NSk2aPkS1iuzmQ725tOIJU52AN
 uPu0xBAprxHymGyJBKKlD6HH2MbvW63KHOzsEwKejCffbC+n1tfjTbkepPoBhyksrqeobUIu+pLtX
 6eOKBMjY0pGwvd3uzUpbbBg+MHsaHReWHW6b2WT1Z59On+sMx7PYcZLDKxxfz4cFjlj4=;
Received: from mail-wr1-f43.google.com ([209.85.221.43])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfGb3-0000000046a-3bzt for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 13:05:07 +0000
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4ec860521d9so2810034f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 20 Dec 2026 05:05:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797771899; x=1798376699; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=1Wlp8Nvw1NetZsBFh0aMWcBT+hF2bE8RC/Hy/Br243E=;
 b=blnv3FLhplcJOWONEMkdWaHAxr45452erHl0LKAQCDwcc412NO8+XXSPvRRdpMnbup
 mVdtGzJ+cL8tkt1+TEP8ilQyikrIA6cDzJ2v59kz0bNviLhycVR1DZz9XOJU7dX0aPo0
 YyrMqdE/UYJ/Xz7GPYWJUbCU/bMd+TzvC56RzyUM+QuUyzVsFbzkfAEG8HTthiViz59H
 vraQwaxC48nbl2rDIV4k4IXBrNKpIXPqZMaFh9j5+/0wxPYr3PkD+EhytV3ezqngFNm2
 QAjCwzOBq0CP3dsBTRZ19sXwo1No6CAUVYoV0aFq0BLTaNs4yb4Dz0TWkJbaNbONKNO1
 8A0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797771899; x=1798376699;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=1Wlp8Nvw1NetZsBFh0aMWcBT+hF2bE8RC/Hy/Br243E=;
 b=Ua2aEJ1ZwcDXu2KoJzc8WkOyds44eDrT5y31IKeajiBSv/76Jw76kTxXgny66NydIj
 m/pOh8SHabJ0m0GDzdCMc+yiUAuSD1F9MB5IQ4nzdyFLN3MPtY/nuu94ZcvHZ58AkBeD
 PAA5e6nC6/Lw+8E4kOEkMz8Fnpg3kTBQV87QbWDjcONmUOIyePnsFIFG+K4lr6uIcfid
 hl/9sicvHz76bjsXsk+WnCz0SD7OuMcHLztyzhztiMkIEhSNfdujaKhzLrB2pr4BZbQU
 V2LwK4GOgBTVuba5r0eTLehVZ8wrjPfmYElE0Us/ckJdMhbizw7Bo/UzHZD8BUHJz6qv
 c7Pg==
X-Forwarded-Encrypted: i=1;
 AL+hErGOd2MJPmbxiizfJwlfvoWkr9hqBTAyxfk9bFKbC15F3tMO15Utyp8SGhHYvSlv5Z2efPAzCEjiYyoeR3Ep@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGbkPnhpyldlD9MGXhJgJfstJiq0TPL+gg1sCpypSJSgPJDld4J
 OrFUJgrHnHMB0tpX0md9gpsVqiGZEsLJbFItQNmmk7jSVk9+vbXolV3A4/nrixF0B6sqBj1lgJC
 12ywNVvfIuIrUThlRlOwd1Q4mlewuqnnQBuVdh3ryszP3nYkBrnNY4myVnvUIcv2bJF46
X-Gm-Gg: AZFdTZfp8QxGim7+eIBDIChKKsx+8/8TuLRvRuOKA0iedPUFvVFgk+FWKsvQTlXg0yr
 E5tXe91mXtARa8HiwtWybdLsD0VDhma/KnY3zGVtP7kN4yc6D53dyVYutuqhZjDT21FAainXwNy
 WJqUrCile4rTGh0rwsyhKAnSAcll12xlK1UfMiF/8NS+2K0xhhEA2tTy6Uh4+ZwJVddO4/nD62E
 JRvdLr+yC6ZuCGJcNKzk/W444QC86nVp2eV780atwtCs6Pks2WYQZLm7bDBf1FasWkpDDqgZgVY
 I+QhGSDa44fmZhah+TZlTX4XlJheMk+7EzyixMHwABS4bbUcAjhlY1w9uEvfChP3XXBQL6VlD8f
 JKZFAE0OwbLWcBfSpvJ3q8sXflrJH4O7WJWM0FVl2aaReSYMDvNzpSJ+UIpbUGtf83FKukUOmZg
 RlmThjLYgvgx3eqo3FlITzqxEolnrl6XiPFPHKsP3T2TqiLI+B7r0Z80urNhadRvlGmo6pTMlJY
 UGryP6uaC3jcWrn6yPoGtmk++IGkpjtv+LavcxLhXzZHbxmbeFgMhIFr4CJzKmX2NDWqAO/TN+S
 Y+buALIOPdVKj5LMek1ssOnIRSo97zWZmpmDbZco1f/nBktSHBr5rJXgm68fImf+uzAmwap7PkL
 jC04SISz1vGCHJvDD2b/La445IKRavm8W5edWUdwuy12Ouzw4ZVoCsiHumUZwlRfALQRS4VDQ4S
 EpA1Xoufy3A1o/K9zr02mft8i+ISkyEbg2SPPmaA==
X-Received: by 2002:a05:600c:1990:b0:4bb:6ac0:6dc1 with SMTP id
 5b1f17b1804b1-4bdb24f0a13mr78446185e9.2.1797771899011; 
 Sun, 20 Dec 2026 05:04:59 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb1056841sm109259605e9.13.2026.12.20.05.04.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 05:04:58 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 20 Dec 2026 13:04:57 +0000
To: Hansaem Wi <hansaemw@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I4acfbc56e62b741c0db77a3aee062c321a4d8a18
X-Gerrit-Change-Number: 2441
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2441?usp=email>
X-Gerrit-Commit: 0538343ecc22bcee5a141d675b2a9116ebd780c3
X-Gerrit-Comment-Date: Sun, 20 Dec 2026 13:04:57 +0000
In-Reply-To: <gerrit.1797392035000.I4acfbc56e62b741c0db77a3aee062c321a4d8a18@gerrit.openvpn.net>
References: <gerrit.1797392035000.I4acfbc56e62b741c0db77a3aee062c321a4d8a18@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MzkyMDM1MDAwLkk0YWNmYmM1NmU2MmI3NDFjMGRiNzdhM2FlZTA2MmMzMjFhNGQ4YTE4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <2a5da3249266f44cff752a68620e7e59377aa575-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfGb3-0000000046a-3bzt
Subject: [Openvpn-devel] [M] Change in openvpn[master]: Escape control
 characters in the OpenSSL certificate subject again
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
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, max@max-fillinger.net, hansaemw@gmail.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>, Max Fillinger <max@max-fillinger.net>
Content-Type: multipart/mixed; boundary="===============9199432395566827751=="
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============9199432395566827751==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="srVzS69h+hs="; charset=UTF-8

--srVzS69h+hs=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Hansaem Wi=2E

Gert Doe=
ring has posted comments on this change by Hansaem Wi=2E ( https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2441?usp=3Demail )

Change subject: Escape con=
trol characters in the OpenSSL certificate subject again
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Build-Request+1

=

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2441?usp=3De=
mail
To unsubscribe, or for help writing mail filters, visit https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-P=
roject: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I4acfbc56e62b741c0d=
b77a3aee062c321a4d8a18
Gerrit-Change-Number: 2441
Gerrit-PatchSet: 1
Gerrit=
-Owner: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <ar=
ne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=
=2Ede>
Gerrit-Reviewer: Max Fillinger <max@max-fillinger=2Enet>
Gerrit-CC: =
openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: H=
ansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openv=
pn@rfc2549=2Eorg>
Gerrit-Comment-Date: Sun, 20 Dec 2026 13:04:57 +0000
Gerr=
it-HasComments: No
Gerrit-Has-Labels: Yes

--srVzS69h+hs=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Hansaem Wi=2E </p>
<p>Gert Doering has =
posted comments on this change by Hansaem Wi=2E</p><p>Patch set 1:<span sty=
le=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padding: 4p=
x;background-color: #d4ffd4;">Build-Request +1</span></p><p><a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2441?usp=3Demail">View Change</a></p=
><ul style=3D"list-style: none; padding: 0;"></ul><p>To view, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2441?usp=3Demail">change 244=
1</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D=
"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><d=
iv itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope i=
temprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itempr=
op=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2441?usp=3Dem=
ail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div s=
tyle=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"dis=
play:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Ger=
rit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I4=
acfbc56e62b741c0db77a3aee062c321a4d8a18 </div>
<div style=3D"display:none">=
 Gerrit-Change-Number: 2441 </div>
<div style=3D"display:none"> Gerrit-Patc=
hSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Hansaem Wi &lt;ha=
nsaemw@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer:=
 Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </d=
iv>
<div style=3D"display:none"> Gerrit-Reviewer: Max Fillinger &lt;max@max=
-fillinger=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn=
-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D=
"display:none"> Gerrit-Attention: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; <=
/div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-=
openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Commen=
t-Date: Sun, 20 Dec 2026 13:04:57 +0000 </div>
<div style=3D"display:none">=
 Gerrit-HasComments: No </div>
<div style=3D"display:none"> Gerrit-Has-Labe=
ls: Yes </div>

</body></html>
--srVzS69h+hs=--


--===============9199432395566827751==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============9199432395566827751==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============9199432395566827751==--

